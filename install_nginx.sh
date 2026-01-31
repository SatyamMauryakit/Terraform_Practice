#!/bin/bash
sudo apt update 
sudo apt install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx

cat << 'EOF' | sudo tee /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Satyam Maurya | DevOps Engineer</title>
    <style>
        body {
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            font-family: Arial, sans-serif;
            color: white;
            text-align: center;
            padding: 40px;
            animation: fadeIn 2s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .container {
            background: rgba(255, 255, 255, 0.12);
            padding: 30px;
            border-radius: 12px;
            width: 70%;
            margin: auto;
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
            backdrop-filter: blur(5px);
            animation: float 4s ease-in-out infinite;
        }

        @keyframes float {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
            100% { transform: translateY(0px); }
        }

        h1 {
            font-size: 42px;
            margin-bottom: 10px;
        }

        h2 {
            font-weight: lighter;
            font-size: 22px;
        }

        p {
            font-size: 19px;
            line-height: 1.6;
        }

        .skills-section {
            margin-top: 40px;
            text-align: left;
            width: 70%;
            margin-left: auto;
            margin-right: auto;
        }

        .skill {
            margin-bottom: 15px;
        }

        .skill-name {
            font-size: 18px;
            margin-bottom: 5px;
        }

        .skill-bar {
            height: 12px;
            background: rgba(255,255,255,0.3);
            border-radius: 6px;
            overflow: hidden;
        }

        .skill-level {
            height: 100%;
            background: #ffcc00;
            width: 0;
            border-radius: 6px;
            animation: grow 2.5s forwards;
        }

        @keyframes grow {
            from { width: 0%; }
            to { width: var(--level); }
        }

        .btn {
            padding: 12px 25px;
            background: #ffcc00;
            color: black;
            font-weight: bold;
            text-decoration: none;
            border-radius: 6px;
            display: inline-block;
            margin-top: 25px;
            transition: 0.3s;
        }

        .btn:hover {
            background: #ffe066;
        }
    </style>
</head>

<body>
    <div class="container">
        <h1>Hello, I'm <span style="color:#ffcc00">Satyam Maurya</span></h1>
        <h2>DevOps Engineer | Cloud Enthusiast | MERN Developer</h2>

        <p>
            This colorful and animated webpage is deployed automatically using <strong>Terraform + Nginx</strong>  
            on an AWS EC2 instance.  
            <br><br>
            I specialize in AWS, Docker, Kubernetes, CI/CD pipelines, automation, and full-stack web development.
        </p>

        <a class="btn" href="https://github.com" target="_blank">Visit My GitHub</a>
    </div>

    <!-- Skills Section -->
    <h1 style="margin-top: 50px;">My Skills</h1>
    <div class="skills-section">

        <div class="skill">
            <div class="skill-name">AWS & Cloud</div>
            <div class="skill-bar">
                <div class="skill-level" style="--level: 90%;"></div>
            </div>
        </div>

        <div class="skill">
            <div class="skill-name">Docker & Kubernetes</div>
            <div class="skill-bar">
                <div class="skill-level" style="--level: 85%;"></div>
            </div>
        </div>

        <div class="skill">
            <div class="skill-name">CI/CD (Jenkins, GitHub Actions)</div>
            <div class="skill-bar">
                <div class="skill-level" style="--level: 80%;"></div>
            </div>
        </div>

        <div class="skill">
            <div class="skill-name">Terraform</div>
            <div class="skill-bar">
                <div class="skill-level" style="--level: 75%;"></div>
            </div>
        </div>

        <div class="skill">
            <div class="skill-name">MERN Stack</div>
            <div class="skill-bar">
                <div class="skill-level" style="--level: 70%;"></div>
            </div>
        </div>

    </div>

</body>
</html>
EOF

# Start Nginx
sudo systemctl start nginx