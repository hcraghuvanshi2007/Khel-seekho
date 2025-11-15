# CONTRIBUTING GUIDELINES
Thankyou for contributing to this project!
Please follow these rules to help us keep our code organized, clean, and easy to manage
---------------------------------------------------------------------------------------


## 1. Branching Rules ##
- Do NOT work directly on main
- Always switch to develop before creating new branches:

  git checkout develop
  git pull

- Then create your feature branch:

  git checkout -b feature/add-login-page

- After making changes, save them:

  git add .
  git commit -m "feat: added login page"
  git push -u origin feature/add-login-page
---

## 2. Commit Message Rules ##

Use these prefixes for your commits:

- feat: new feature  
- fix: bug fix  
- style: UI/formatting only  
- refactor: code cleanup/improvement   
- chore: small updates like folder changes
- Db: for any changes in data base 

Example:
   feat: added new training video upload form
   
   ---

## 3. Pull Request (PR) Rules ##

When your feature is ready:

### ✔ Create a Pull Request **to `develop`**, NOT to main.

### PR Must Include:
- What you changed  
- Why the change was needed  
- How to test it  

### Rules:
- Do NOT merge without review  
- Code must not break the project  
- Remove print/debug lines before PR

---

## 4. Code Quality Rules ##

- Write clean, readable code  
- Add comments for complex logic  
- Keep functions short and meaningful  
- Do NOT upload large files, videos, or secrets (`.env`)  
---


 ## 5.Need Help ##
 If you are confused or stuck, ask in the group.  
 No one works alone — we are a team! 😊

 --Regard Team Nebula--
