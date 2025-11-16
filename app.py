# ====================================================================
# All Routes with Proper Database Integration
# ====================================================================

from flask import Flask, render_template, request, redirect, url_for, flash, session, jsonify
from flask_mysqldb import MySQL
from dotenv import load_dotenv
import os
import json
from datetime import datetime
from functools import wraps
import traceback


# Load environment variables from .env file
load_dotenv()

# Initialize Flask app
app = Flask(__name__)
app.secret_key = os.environ.get('SECRET_KEY', 'your_default_secret_key')

# ====================================================================
# CONFIGURATION
# ====================================================================
from config import (
    MYSQL_HOST,
    MYSQL_USER,
    MYSQL_PASSWORD,
    MYSQL_DB,
    MYSQL_PORT,
    MYSQL_SSL_CA
)

# Apply DB Settings
app.config['MYSQL_HOST'] = MYSQL_HOST
app.config['MYSQL_USER'] = MYSQL_USER
app.config['MYSQL_PASSWORD'] = MYSQL_PASSWORD
app.config['MYSQL_DB'] = MYSQL_DB
app.config['MYSQL_PORT'] = MYSQL_PORT

# SSL REQUIRED for Aiven
app.config['MYSQL_CLIENT_FLAGS'] = [1]  # CLIENT_SSL
app.config['MYSQL_SSL_CA'] = 'ca.pem'


# Initialize MySQL
mysql = MySQL(app)

# ====================================================================
# HELPER FUNCTIONS
# ====================================================================

def login_required(f):
    """Decorator to check if user is logged in"""
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if 'user_id' not in session:
            flash('Please login first!', 'error')
            return redirect(url_for('login'))
        return f(*args, **kwargs)
    return decorated_function

# ====================================================================
# HOME ROUTE - LANDING PAGE
# ====================================================================

@app.route('/')
def index():
    """Show landing page"""
    if 'user_id' in session:
        return redirect(url_for('recommendations'))
    else:
        return render_template('landing_page.html')

# ====================================================================
# LOGIN ROUTE
# ====================================================================

@app.route('/login', methods=['GET', 'POST'])
def login():
    """Page 1: User Login"""
    if request.method == 'POST':
        email = request.form.get('email', '').strip()
        password = request.form.get('password', '').strip()

        if not email or not password:
            flash('Email and password are required!', 'error')
            return redirect(url_for('login'))

        try:
            cur = mysql.connection.cursor()
            cur.execute("""
                SELECT id, name, email, profile_completed
                FROM users
                WHERE email = %s AND password = %s
            """, (email, password))
            user = cur.fetchone()
            cur.close()

            if user:
                session['user_id'] = user[0]
                session['user_name'] = user[1]
                session['email'] = user[2]

                if user[3]:
                    flash(f'Welcome back, {user[1]}!', 'success')
                    return redirect(url_for('recommendations'))
                else:
                    flash(f'Welcome, {user[1]}! Let\'s complete your profile.', 'success')
                    return redirect(url_for('start_journey'))
            else:
                flash('Invalid email or password', 'error')
                return redirect(url_for('login'))
        except Exception as e:
            print(f"Login error: {e}")
            flash('Database error. Please try again.', 'error')
            return redirect(url_for('login'))

    return render_template('login.html')

# ====================================================================
# REGISTER ROUTE
# ====================================================================

@app.route('/register', methods=['GET', 'POST'])
def register():
    """User Registration"""
    if request.method == 'POST':
        name = request.form.get('name', '').strip()
        email = request.form.get('email', '').strip()
        password = request.form.get('password', '').strip()

        if not all([name, email, password]):
            flash('All fields are required!', 'error')
            return redirect(url_for('register'))

        try:
            cur = mysql.connection.cursor()
            cur.execute("SELECT id FROM users WHERE email = %s", (email,))
            if cur.fetchone():
                flash('Email already registered!', 'error')
                cur.close()
                return redirect(url_for('register'))

            cur.execute("""
                INSERT INTO users (name, email, password, profile_completed, onboarding_step)
                VALUES (%s, %s, %s, FALSE, 1)
            """, (name, email, password))

            user_id = cur.lastrowid

            cur.execute("""
                INSERT INTO onboarding_sessions (user_id, profile_data)
                VALUES (%s, %s)
            """, (user_id, json.dumps({})))

            mysql.connection.commit()
            cur.close()

            session['user_id'] = user_id
            session['user_name'] = name
            session['email'] = email

            flash('Registration successful! Let\'s start your journey.', 'success')
            return redirect(url_for('start_journey'))
        except Exception as e:
            print(f"Registration error: {e}")
            flash('Registration failed. Please try again.', 'error')
            return redirect(url_for('register'))

    return render_template('register.html')

# ====================================================================
# START JOURNEY ROUTE
# ====================================================================

@app.route('/start-journey')
@login_required
def start_journey():
    """Page 2: Start Your Journey"""
    return render_template('start_journey.html', user_name=session.get('user_name'))

# ====================================================================
# CREATE PROFILE ROUTE
# ====================================================================

@app.route('/onboarding/create-profile', methods=['GET', 'POST'])
@login_required
def create_profile():
    """Page 3: Create Basic Profile"""
    user_id = session['user_id']

    if request.method == 'POST':
        full_name = request.form.get('full_name', '').strip()
        height = request.form.get('height', '').strip()
        weight = request.form.get('weight', '').strip()
        fitness_level = request.form.get('fitness_level', '').strip()

        if not all([full_name, height, weight, fitness_level]):
            flash('All required fields must be filled!', 'error')
            return redirect(url_for('create_profile'))

        try:
            cur = mysql.connection.cursor()
            cur.execute("""
                UPDATE users
                SET name = %s, height = %s, weight = %s, activity_level = %s
                WHERE id = %s
            """, (full_name, height, weight, fitness_level, user_id))
            mysql.connection.commit()
            cur.close()

            flash('Profile created! Now let\'s check your sports experience.', 'success')
            return redirect(url_for('sports_experience'))
        except Exception as e:
            print(f"Create profile error: {e}")
            flash('Error saving profile. Please try again.', 'error')
            return redirect(url_for('create_profile'))

    try:
        cur = mysql.connection.cursor()
        cur.execute("""
            SELECT id, name, email, height, weight, activity_level FROM users WHERE id = %s
        """, (user_id,))
        user = cur.fetchone()
        cur.close()
        return render_template('create_profile.html', user=user)
    except Exception as e:
        print(f"Error in GET create_profile: {e}")
        return render_template('create_profile.html', user=None)

# ====================================================================
# SPORTS EXPERIENCE ROUTE
# ====================================================================

@app.route('/onboarding/sports-experience', methods=['GET', 'POST'])
@login_required
def sports_experience():
    """Page 4: Sports Experience"""
    user_id = session['user_id']

    if request.method == 'POST':
        prior_exp = request.form.get('prior_experience', '').strip()

        if prior_exp not in ['yes', 'no']:
            flash('Please select Yes or No!', 'error')
            return redirect(url_for('sports_experience'))

        try:
            cur = mysql.connection.cursor()
            if prior_exp == 'yes':
                cur.execute("""
                    UPDATE onboarding_sessions
                    SET prior_experience = TRUE
                    WHERE user_id = %s
                """, (user_id,))
            else:
                cur.execute("""
                    UPDATE onboarding_sessions
                    SET prior_experience = FALSE
                    WHERE user_id = %s
                """, (user_id,))
            mysql.connection.commit()
            cur.close()

            if prior_exp == 'yes':
                return redirect(url_for('experience_questionnaire'))
            else:
                return redirect(url_for('sports_selection'))
        except Exception as e:
            print(f"Sports experience error: {e}")
            flash('Error processing your choice. Please try again.', 'error')
            return redirect(url_for('sports_experience'))

    return render_template('sports_experience.html')

# ====================================================================
# QUESTIONNAIRE ROUTE
# ====================================================================

@app.route('/onboarding/questionnaire', methods=['GET', 'POST'])
@login_required
def experience_questionnaire():
    """Page 5A: Enhanced Questionnaire"""
    user_id = session['user_id']

    if request.method == 'POST':
        sport_played = request.form.get('sport_played', '').strip()
        years_experience = request.form.get('years_experience', '').strip()
        competition_level = request.form.get('competition_level', '').strip()
        goal = request.form.get('goal', '').strip()
        hours_per_week = request.form.get('hours_per_week', '').strip()

        if not all([sport_played, years_experience, competition_level, goal, hours_per_week]):
            flash('Please fill in all fields!', 'error')
            return redirect(url_for('experience_questionnaire'))

        try:
            exp_details = {
                'sport_played': sport_played,
                'years_experience': years_experience,
                'competition_level': competition_level,
                'goal': goal,
                'hours_per_week': hours_per_week
            }

            cur = mysql.connection.cursor()
            cur.execute("""
                UPDATE onboarding_sessions
                SET experience_details = %s
                WHERE user_id = %s
            """, (json.dumps(exp_details), user_id))
            mysql.connection.commit()
            cur.close()

            flash('Experience details saved! Now select your target sport.', 'success')
            return redirect(url_for('sports_selection'))
        except Exception as e:
            print(f"Questionnaire error: {e}")
            flash('Error saving experience details. Please try again.', 'error')
            return redirect(url_for('experience_questionnaire'))

    return render_template('questionnaire.html')

# ====================================================================
# SPORTS SELECTION ROUTE
# ====================================================================

@app.route('/onboarding/sports-selection', methods=['GET', 'POST'])
@login_required
def sports_selection():
    """Page 5B: Select Target Sport"""
    user_id = session['user_id']

    if request.method == 'POST':
        sport_selected = request.form.get('sport', '').strip()

        if not sport_selected:
            flash('Please select a sport!', 'error')
            return redirect(url_for('sports_selection'))

        try:
            cur = mysql.connection.cursor()
            cur.execute("""
                UPDATE onboarding_sessions
                SET sport_selected = %s
                WHERE user_id = %s
            """, (sport_selected, user_id))
            mysql.connection.commit()
            cur.close()

            flash('Sport selected! Now let\'s review your information.', 'success')
            return redirect(url_for('review_information'))
        except Exception as e:
            print(f"Sports selection error: {e}")
            flash('Error selecting sport. Please try again.', 'error')
            return redirect(url_for('sports_selection'))

    sports = [
        {'name': 'Basketball', 'icon': '🏀'},
        {'name': 'Football', 'icon': '⚽'},
        {'name': 'Wrestling', 'icon': '🤼'},
        {'name': 'Powerlifting', 'icon': '🏋️'},
        {'name': 'Calisthenics', 'icon': '🤸'},
        {'name': 'Cricket', 'icon': '🏏'},
        {'name': 'Tennis', 'icon': '🎾'},
        {'name': 'Yoga', 'icon': '🧘'},
    ]

    return render_template('sports_selection.html', sports=sports)

# ====================================================================
# REVIEW INFORMATION ROUTE
# ====================================================================

@app.route('/onboarding/review-information', methods=['GET', 'POST'])
@login_required
def review_information():
    """Page 6: Review Information"""
    user_id = session['user_id']

    if request.method == 'POST':
        try:
            cur = mysql.connection.cursor()
            cur.execute("""
                UPDATE users
                SET profile_completed = TRUE
                WHERE id = %s
            """, (user_id,))
            mysql.connection.commit()
            cur.close()

            flash('Profile locked! Getting your personalized plan...', 'success')
            return redirect(url_for('recommendations'))
        except Exception as e:
            print(f"Review confirmation error: {e}")
            flash('Error confirming profile. Please try again.', 'error')
            return redirect(url_for('review_information'))

    try:
        cur = mysql.connection.cursor()
        cur.execute("""
            SELECT name, email, height, weight, activity_level
            FROM users
            WHERE id = %s
        """, (user_id,))
        user_info = cur.fetchone()

        cur.execute("""
            SELECT profile_data, prior_experience, experience_details, sport_selected
            FROM onboarding_sessions
            WHERE user_id = %s
        """, (user_id,))
        onboarding_info = cur.fetchone()
        cur.close()

        profile_data = json.loads(onboarding_info[0]) if onboarding_info and onboarding_info[0] else {}
        experience_details = json.loads(onboarding_info[2]) if onboarding_info and onboarding_info[2] else {}

        user_data = {
            'name': user_info[0],
            'email': user_info[1],
            'height': user_info[2],
            'weight': user_info[3],
            'fitness_level': user_info[4],
            'occupation': profile_data.get('occupation', 'N/A'),
            'prior_experience': 'Yes' if (onboarding_info and onboarding_info[1]) else 'No',
            'experience_details': experience_details,
            'sport_selected': onboarding_info[3] if onboarding_info else 'Not Selected'
        }

        return render_template('review_information.html', user_data=user_data)
    except Exception as e:
        print(f"Review information error: {e}")
        flash('Error loading your information. Please try again.', 'error')
        return redirect(url_for('sports_selection'))

# ====================================================================
# RECOMMENDATIONS ROUTE
# ====================================================================

@app.route('/onboarding/recommendations')
@login_required
def recommendations():
    """Page 7: Personalized Training Plan"""
    user_id = session['user_id']

    try:
        cur = mysql.connection.cursor()
        cur.execute("SELECT activity_level FROM users WHERE id = %s", (user_id,))
        user = cur.fetchone()

        cur.execute("SELECT sport_selected FROM onboarding_sessions WHERE user_id = %s", (user_id,))
        onboarding = cur.fetchone()
        cur.close()

        activity_level = user[0] if user else 'sedentary'
        sport = onboarding[0] if onboarding else 'General'

        recommendations_data = [
            {'title': 'Fitness Foundation', 'description': 'Building basic athletic fitness'},
            {'title': 'Movement Quality', 'description': 'Proper technique and form'},
            {'title': 'Conditioning', 'description': 'Building endurance and strength'}
        ]

        return render_template('recommendations.html',
                             sport=sport,
                             activity_level=activity_level,
                             recommendations=recommendations_data,
                             user_name=session.get('user_name'))
    except Exception as e:
        # Removed debug print statement as requested
        flash('Error loading your training plan. Please try again.', 'error')
        return redirect(url_for('start_journey'))

# ====================================================================
# COACHES NEARBY ROUTE
# ====================================================================

@app.route('/onboarding/coaches-nearby')
@login_required
def coaches_nearby():
    """Page 8: Show nearby coaches with proper database retrieval"""
    user_id = session['user_id']

    try:
        cur = mysql.connection.cursor()

        # Get user's sport selection from database 
        cur.execute(
            "SELECT sport_selected FROM onboarding_sessions WHERE user_id = %s",
            (user_id,)
        )
        onboarding = cur.fetchone()
        # Get the selected sport; if None, still render page but with empty coaches
        sport = onboarding[0] if (onboarding and onboarding[0]) else None



        # Get coaches for the selected sport only
        if sport:
            cur.execute("""
                SELECT id, name, experience, location, email, phone, qualification,
                       average_rating, total_reviews, latitude, longitude
                FROM coaches
                WHERE sport = %s
                ORDER BY average_rating DESC
            """, (sport,))
        else:
            # If no sport selected, fetch empty result (coaches will be empty list)
            cur.execute("""
                SELECT id, name, experience, location, email, phone, qualification,
                       average_rating, total_reviews, latitude, longitude
                FROM coaches
                WHERE 1=0
            """)

        coaches = cur.fetchall()


        # Format coaches data with reviews
        coaches_with_reviews = []
        for coach in coaches:
            coach_id = coach[0]

            # Get reviews for each coach
            try:
                cur.execute("""
                    SELECT u.name, cr.rating, cr.review_text, cr.created_at
                    FROM coach_reviews cr
                    JOIN users u ON cr.user_id = u.id
                    WHERE cr.coach_id = %s
                    ORDER BY cr.created_at DESC
                    LIMIT 5
                """, (coach_id,))
                reviews = cur.fetchall()
            except:
                reviews = []

            # Check if current user has already reviewed this coach
            try:
                cur.execute(
                    "SELECT id FROM coach_reviews WHERE coach_id = %s AND user_id = %s",
                    (coach_id, user_id)
                )
                user_review = cur.fetchone()
            except:
                user_review = None

            coaches_with_reviews.append({
                'id': coach[0],
                'name': coach[1],
                'experience': coach[2],
                'location': coach[3],
                'email': coach[4],
                'phone': coach[5],
                'qualification': coach[6],
                'average_rating': float(coach[7]) if coach[7] else 0.0,
                'total_reviews': coach[8],
                'latitude': coach[9] if coach[9] else 28.6139,
                'longitude': coach[10] if coach[10] else 77.2090,
                'reviews': reviews,
                'user_already_reviewed': bool(user_review)
            })

        cur.close()

        return render_template('coaches_nearby.html',
                             coaches=coaches_with_reviews,
                             sport=sport,
                             user_name=session.get('user_name'))

    except Exception as e:
        print(f"Coaches nearby error: {e}")
        traceback.print_exc()
        flash('Error loading coaches. Please try again. Check server logs for details.', 'error')
        return redirect(url_for('recommendations'))

# ====================================================================
# LOGOUT ROUTE
# ====================================================================

@app.route('/logout')
def logout():
    """Logout user"""
    session.clear()
    flash('Logged out successfully!', 'success')
    return redirect(url_for('index'))


@app.route('/submit_review/<int:coach_id>', methods=['POST'])
@login_required
def submit_review(coach_id):
    """Accept a review submission for a coach and update averages."""
    user_id = session.get('user_id')
    rating = request.form.get('rating')
    review_text = request.form.get('review_text', '').strip()

    try:
        rating_val = int(rating) if rating else None
    except ValueError:
        rating_val = None

    if not rating_val or rating_val < 1 or rating_val > 5:
        flash('Please provide a valid rating between 1 and 5.', 'error')
        return redirect(url_for('coaches_nearby'))

    try:
        cur = mysql.connection.cursor()
        # Insert review
        cur.execute("""
            INSERT INTO coach_reviews (coach_id, user_id, rating, review_text)
            VALUES (%s, %s, %s, %s)
        """, (coach_id, user_id, rating_val, review_text))

        # Update coach aggregate (total_reviews, average_rating)
        cur.execute("SELECT average_rating, total_reviews FROM coaches WHERE id = %s", (coach_id,))
        row = cur.fetchone()
        if row:
            cur_avg = float(row[0]) if row[0] is not None else 0.0
            cur_total = int(row[1]) if row[1] is not None else 0
            new_total = cur_total + 1
            new_avg = ((cur_avg * cur_total) + rating_val) / new_total
            cur.execute("""
                UPDATE coaches
                SET average_rating = %s, total_reviews = %s
                WHERE id = %s
            """, (round(new_avg,2), new_total, coach_id))

        mysql.connection.commit()
        cur.close()

        flash('Thanks for your review!', 'success')
        return redirect(url_for('coaches_nearby'))
    except Exception as e:
        traceback.print_exc()
        flash('Error submitting review. Please try again.', 'error')
        return redirect(url_for('coaches_nearby'))


@app.route('/debug/coaches')
def debug_coaches():
    """Debug endpoint: returns sport and number of coaches for current session user"""
    user_id = session.get('user_id')
    if not user_id:
        return jsonify({'error': 'not logged in', 'message': 'Please login and try again.'}), 401

    try:
        cur = mysql.connection.cursor()
        cur.execute("SELECT sport_selected FROM onboarding_sessions WHERE user_id = %s", (user_id,))
        onboarding = cur.fetchone()
        sport = onboarding[0] if (onboarding and onboarding[0]) else 'General'

        if isinstance(sport, str) and sport.strip().lower() == 'general':
            cur.execute("SELECT COUNT(*) FROM coaches")
        else:
            cur.execute("SELECT COUNT(*) FROM coaches WHERE sport = %s", (sport,))

        count = cur.fetchone()[0]
        cur.close()

        print(f"DEBUG /debug/coaches -> user_id={user_id}, sport={sport}, count={count}")
        return jsonify({'sport': sport, 'count': int(count)})
    except Exception as e:
        traceback.print_exc()
        return jsonify({'error': str(e)}), 500

# ====================================================================
# ERROR HANDLERS
# ====================================================================

@app.errorhandler(404)
def page_not_found(error):
    """Handle 404 errors"""
    return render_template('404.html'), 404

@app.errorhandler(500)
def internal_error(error):
    """Handle 500 errors"""
    return render_template('500.html'), 500

# ====================================================================
# MAIN
# ====================================================================

if __name__ == '__main__':
    print("=" * 60)
    print("🏃 Khel Seekho - Sports Training App")
    print("=" * 60)
    print(f"Database: {app.config.get('MYSQL_DB')}")
    print(f"Host: {app.config.get('MYSQL_HOST')}")
    print("=" * 60)
    print("\n✅ Starting Flask server...")
    print("Visit: http://localhost:5000/\n")
    app.run(debug=True, host='localhost', port=5000)
