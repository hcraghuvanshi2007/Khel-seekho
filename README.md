#🏏 Khel Seekho – Sports Learning & Coaching Platform
---

A full-stack Flask web application designed to help users learn, select, and train for sports.
The platform includes user registration, login, coaching recommendations, venue search, training plans, experience tracking, and more.

Live Link (Render):
👉 https://khel-seekho12-1.onrender.com

---

⭐ Features
🧑‍💻 User Features
---
User Registration & Login
Profile Creation
Sports Selection 
Personalized Sports Recommendations
Training Plan Suggestions
Nearby Coaches

🏅 Coach Features
---
Coaches Listing
Coach Reviews & Inquiries
Venue Search

---

🛠 Tech Stack
---
Frontend
HTML5, CSS3

Backend
Python Flask
Flask-MySQLdb
Session Management
Form Handling & Validation

Database
Aiven MySQL (Free Tier) with SSL Enabled
Tables include:
users
coaches
coach_reviews
venues
training_plans
sports_experience
onboarding_sessions
user_video_history

Hosting
Backend: Render
Database: Aiven MySQL (with SSL CA certificate)

---

📁 Project Structure
---
khel-seekho/
│
├── app.py
├── config.py
├── ca.pem
├── .env
├── requirements.txt
│
├── templates/
│   ├── base.html
│   ├── landing_page.html
│   ├── login.html
│   ├── register.html
│   ├── recommendations.html
│   ├── questionnaire.html
│   ├── create_profile.html
│   ├── coaches_nearby.html
│   ├── start_journey.html
│   ├── sports_selection.html
│   ├── sports_experience.html
│   ├── review_information.html
│   ├── 404.html
│   ├── 500.html
│
├── static/
│   ├── css/
│   |── font/
│
└── routes/

---

🔌 Database Setup (Aiven MySQL)
---
1.Upload schema.sql into Aiven using MySQL Workbench
2.Add your Machine IP in "Allowed Inbound IP Addresses"
3.Use provided credentials
4.Download ca.pem and place in project root

---

🚀 Running Locally
---
1. Install dependencies
pip install -r requirements.txt

2. Run Flask
python app.py


App runs at:
👉 http://127.0.0.1:5000

---

🌍 Deployment on Render
Steps:
---
1.Push project to GitHub
2.Create new Render Web Service
3.Build Command
4.pip install -r requirements.txt
5.Start Command
 |--gunicorn app:app
6.Add environment variables (same as .env)
7.Deploy!

---

🧪 Testing
---
1.Tested user registration ✔
2.Login authentication ✔
3.Database connectivity with SSL ✔
4.Pages render properly ✔
5.Error pages: 404.html & 500.html ✔
6.Render deployment ✔

---

📧 Contact
---

If you have any questions or want improvements:
mrsameer12082006@gmail.com
kartik.s1280@gmail.com
ayeshsrivastava@gmail.com
hcraghuvanshi2007@gmail.com

Contributors
---
Sameer Mishra
Kartik Sharma
Ayesh Shrivastava
Himanchal Raghuvanshi



