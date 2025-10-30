# 🧰 Prompt-Powered Kickstart: Ruby Mini Blog Generator

## 📖 Overview
This project — **Personal Mini Blog Generator** — is a simple static blog generator built using **pure Ruby**.  
It reads Markdown files from the `posts/` folder, processes them using **ERB templates**, and outputs static HTML pages to the `public/` directory.  

The project was developed as part of the **Moringa AI Capstone**, under the theme:
> “Prompt-Powered Kickstart: Building a Beginner’s Toolkit for a New Technology.”

By leveraging **Generative AI prompts**, this toolkit helps beginners quickly learn Ruby fundamentals while building something practical — a mini blog engine.

---

## 🎯 Project Objective
- Learn Ruby through AI-assisted exploration.  
- Build a runnable, minimal project showcasing Ruby’s strengths in templating and file handling.  
- Document every learning step and make it easy for others to replicate.  

---

## 💎 What This Project Does
1. Reads Markdown blog posts from `/posts`.  
2. Uses Ruby’s **ERB** templates (`/templates/layout.erb` and `post.erb`) to wrap each post in HTML.  
3. Saves the generated files to `/public`, along with a CSS stylesheet.  
4. Outputs a ready-to-view static blog website — no database or web server needed!

---

## 🧩 Project Structure
personalmini_blog/
├── bloggen.rb # Main Ruby script (core generator)
├── posts/ # Markdown blog posts
│ ├── welcome.md
│ └── ruby_without_rails.md
├── templates/ # ERB templates
│ ├── layout.erb
│ └── post.erb
├── public/ # Generated output (HTML + CSS)
│ └── style.css
├── README.md # You’re reading this file
└── prompts.md # AI prompt journal


---

## ⚙️ System Requirements
- **Ruby** ≥ 2.5  
- Any OS (Linux, macOS, or Windows)  
- Text editor (VS Code recommended)  
- No external gems required (uses Ruby standard library only)

---

## 🚀 Setup & Running the Project
1. **Clone or extract** this project folder.  
2. Open your terminal and navigate into:
   ```bash
   cd personalmini_blog

3. Check Ruby installation:

ruby -v

4. Install the required gems:

    ruby bloggen.rb

5. Run the generator:

     ruby bloggen.rb


6. View your blog:

    Open the generated HTML files inside the /public folder using your browser.