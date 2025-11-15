from flask import Blueprint, request, render_template, redirect, url_for, flash
from flask_mysqldb import MySQL

user_bp = Blueprint('user', __name__)
mysql = MySQL()

@user_bp.route('/register', methods=['GET', 'POST'])
def register():
    if request.method == 'POST':
        # Get form data
        name = request.form.get('name')
        email = request.form.get('email')
        age = request.form.get('age')
        height = request.form.get('height')
        weight = request.form.get('weight')
        gender = request.form.get('gender')
        activity_level = request.form.get('activity_level')
        
        # Insert into database
        cur = mysql.connection.cursor()
        cur.execute("""
            INSERT INTO users (name, email, age, height, weight, gender, activity_level) 
            VALUES (%s, %s, %s, %s, %s, %s, %s)
        """, (name, email, age, height, weight, gender, activity_level))
        mysql.connection.commit()
        user_id = cur.lastrowid
        cur.close()
        
        flash('Registration successful!', 'success')
        return redirect(url_for('user.success', user_id=user_id))
    
    return render_template('register.html')

@user_bp.route('/success/<int:user_id>')
def success(user_id):
    return render_template('success.html', user_id=user_id)
