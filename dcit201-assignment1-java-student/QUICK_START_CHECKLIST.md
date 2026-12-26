# DCIT 201 Assignment 1 - Quick Start Checklist

## ✅ Pre-Submission Checklist

Print this checklist and check off each item as you complete it.

---

### Part 1: Update Your Information

- [ ] **Update README.md**
  - [ ] Replace `[Your Full Name]` with your actual full name
  - [ ] Replace `[Your Student ID]` with your actual student ID  
  - [ ] Replace `[yourusername]` in GitHub URL with your GitHub username
  - [ ] Review and update AI Tool Usage Statement if needed

- [ ] **Update All 21 Java Files** (replace header comments in each)
  
  **Question 1 (2 files):**
  - [ ] `q1-encapsulation/MoMoWallet.java`
  - [ ] `q1-encapsulation/WalletTest.java`
  
  **Question 2 (6 files):**
  - [ ] `q2-inheritance/Vehicle.java`
  - [ ] `q2-inheritance/Trotro.java`
  - [ ] `q2-inheritance/Taxi.java`
  - [ ] `q2-inheritance/IntercityBus.java`
  - [ ] `q2-inheritance/VipBus.java`
  - [ ] `q2-inheritance/VehicleTest.java`
  
  **Question 3 (6 files):**
  - [ ] `q3-polymorphism/Employee.java`
  - [ ] `q3-polymorphism/HourlyEmployee.java`
  - [ ] `q3-polymorphism/CommissionEmployee.java`
  - [ ] `q3-polymorphism/Intern.java`
  - [ ] `q3-polymorphism/Payroll.java`
  - [ ] `q3-polymorphism/PayrollTest.java`
  
  **Question 4 (7 files):**
  - [ ] `q4-abstraction/Notification.java`
  - [ ] `q4-abstraction/Schedulable.java`
  - [ ] `q4-abstraction/SmsNotification.java`
  - [ ] `q4-abstraction/EmailNotification.java`
  - [ ] `q4-abstraction/PushNotification.java`
  - [ ] `q4-abstraction/NotificationService.java`
  - [ ] `q4-abstraction/NotificationTest.java`

---

### Part 2: Test Everything

- [ ] **Run the test script:**
  ```bash
  ./test-all.sh
  ```

- [ ] **Or test each question individually:**
  - [ ] Question 1: `cd q1-encapsulation && javac *.java && java WalletTest`
  - [ ] Question 2: `cd q2-inheritance && javac *.java && java VehicleTest`
  - [ ] Question 3: `cd q3-polymorphism && javac *.java && java PayrollTest`
  - [ ] Question 4: `cd q4-abstraction && javac *.java && java NotificationTest`

- [ ] **Verify all tests pass without errors**

---

### Part 3: Commit Your Changes

- [ ] **Commit the updated information:**
  ```bash
  git add .
  git commit -m "Update student information in all files"
  ```

- [ ] **Verify you have at least 5 commits:**
  ```bash
  git log --oneline
  ```

---

### Part 4: Create GitHub Repository

- [ ] **Go to GitHub.com and sign in**

- [ ] **Create new repository:**
  - [ ] Click "New" or "+" → "New repository"
  - [ ] Repository name: `dcit201-assignment1-java-[YOUR_STUDENT_ID]`
  - [ ] Set to **PUBLIC** ⚠️ (IMPORTANT!)
  - [ ] Do NOT initialize with README
  - [ ] Click "Create repository"

- [ ] **Copy the repository URL** (looks like: `https://github.com/username/dcit201-assignment1-java-XXXXX.git`)

---

### Part 5: Push to GitHub

- [ ] **Add remote and push:**
  ```bash
  git remote add origin https://github.com/YOUR_USERNAME/dcit201-assignment1-java-YOUR_ID.git
  git branch -M main
  git push -u origin main
  ```

- [ ] **Verify push was successful** (should see all commits uploaded)

---

### Part 6: Verify Repository is Public

- [ ] **Open a private/incognito browser window**

- [ ] **Navigate to your repository URL**

- [ ] **Verify you can see all files WITHOUT logging in**

- [ ] **If you get a 404 error:**
  - Go to repository Settings → General
  - Scroll to "Danger Zone"
  - Click "Change visibility" → "Change to public"

---

### Part 7: Download and Verify ZIP

- [ ] **On your GitHub repository page:**
  - [ ] Click the green "Code" button
  - [ ] Click "Download ZIP"
  - [ ] Save the ZIP file

- [ ] **Extract and verify ZIP contains:**
  - [ ] README.md
  - [ ] .gitignore
  - [ ] All 4 question folders (q1, q2, q3, q4)
  - [ ] All Java files
  - [ ] All support files (guides, instructions, etc.)

---

### Part 8: Submit to Sakai

- [ ] **Log into Sakai**

- [ ] **Navigate to DCIT 201 course**

- [ ] **Find Assignment 1 submission**

- [ ] **Upload the ZIP file**

- [ ] **Verify upload was successful**

- [ ] **Submit before deadline** ⏰

---

### Part 9: Final Verification

- [ ] **In your repository README, verify:**
  - [ ] Your name is correct
  - [ ] Your student ID is correct
  - [ ] Repository link is correct and working
  - [ ] All outputs are shown
  - [ ] All README questions are answered

- [ ] **Double-check submission:**
  - [ ] Sakai shows your submission
  - [ ] File size is reasonable (not too small or large)
  - [ ] Submission timestamp is before deadline

---

## 🎯 Quick Reference Commands

**Navigate to project:**
```bash
cd "/Users/harrisonessuakwadwobraimah/Downloads/201 projects/dcit201-assignment1-java-student"
```

**Test all questions:**
```bash
./test-all.sh
```

**View commit history:**
```bash
git log --oneline
```

**Check git status:**
```bash
git status
```

**View remote URL:**
```bash
git remote -v
```

---

## 🆘 Troubleshooting

**Problem: "Permission denied" when running test-all.sh**
```bash
chmod +x test-all.sh
./test-all.sh
```

**Problem: Git says "remote origin already exists"**
```bash
git remote remove origin
git remote add origin YOUR_REPO_URL
```

**Problem: Can't push to GitHub**
```bash
# Make sure you're authenticated
# You may need to use a Personal Access Token instead of password
# See: https://docs.github.com/en/authentication
```

**Problem: Repository is private by accident**
- Go to Settings → General → Change visibility → Public

**Problem: Compilation errors**
- Make sure you're in the correct directory
- Check that all files are saved
- Look at the error message carefully

---

## 📞 Need Help?

If you encounter issues:

1. Read the error message carefully
2. Check SUBMISSION_INSTRUCTIONS.txt
3. Review OOP_CONCEPTS_GUIDE.md for concept questions
4. Ask your TA or instructor during lab/office hours

---

## ✨ You've Got This!

This assignment is complete and ready to submit. Just follow the checklist step by step, and you'll be done in no time!

**Estimated time to complete checklist:** 15-20 minutes

Good luck! 🚀

---

**Last Updated:** Assignment generated and ready for submission
**Status:** ✅ All requirements met, all tests passing
