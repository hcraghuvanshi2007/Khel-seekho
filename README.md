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

📷Output
---

1.<img width="1920" height="1080" alt="Screenshot (33)" src="https://github.com/user-attachments/assets/06ba49a5-6232-4494-a92c-15eeb6fe4752" />

2.<img width="1920" height="1080" alt="Screenshot (34)" src="https://github.com/user-attachments/assets/ef0cc9c2-db0d-4432-a8e9-c474045bed96" />

3.<img width="1920" height="1080" alt="Screenshot (35)" src="https://github.com/user-attachments/assets/2b23a869-feca-494d-85c5-8da65eeb6221" />

4.<img width="1920" height="1080" alt="Screenshot (36)" src="https://github.com/user-attachments/assets/94b7ecf3-9ecb-4cff-bd1e-ff95d56bd4af" />

5.<img width="1920" height="1080" alt="Screenshot (37)" src="https://github.com/user-attachments/assets/10c46c87-3e97-4cb6-81ff-cccdbad53db0" />

6.<img width="1920" height="1080" alt="Screenshot (38)" src="https://github.com/user-attachments/assets/e28af292-72b6-42ab-abee-34d81cb007dd" />

7.<img width="1920" height="1080" alt="Screenshot (39)" src="https://github.com/user-attachments/assets/b8260d3e-6c3f-4493-b7a4-7dee3fd32ee5" />

8.<img width="1920" height="1080" alt="Screenshot (40)" src="https://github.com/user-attachments/assets/fe7aca9e-8b45-4669-8c33-68a3579fddfd" />

9.<img width="1920" height="1080" alt="Screenshot (41)" src="https://github.com/user-attachments/assets/5a648a33-f5d8-4d3c-968a-075260e99ed8" />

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
1.mrsameer12082006@gmail.com
2.kartik.s1280@gmail.com
3.ayeshsrivastava@gmail.com
4.hcraghuvanshi2007@gmail.com

Contributors
---
1.Sameer Mishra
2.Kartik Sharma
3.Ayesh Shrivastava
4.Himanchal Raghuvanshi



