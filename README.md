# SproutWave Media Website

A responsive, single-page agency website for SproutWave Media.

## Stack
- HTML5
- CSS3
- Vanilla JavaScript

## Run locally
Open `index.html` in a browser. No build step or package installation is required.

## Features
- Responsive layout and mobile navigation
- Services, work snapshots, process and contact sections
- WhatsApp lead-generation links
- Accessible navigation labels and semantic page structure

## Customise before launch
- Replace the illustrative project visuals with approved portfolio images.
- Confirm all service descriptions and contact details.
- Add a privacy notice and a real form endpoint if you want enquiries by email.
- Connect a custom domain after hosting is configured.

## Deploy
This is a static site and can be published with GitHub Pages or a static hosting provider.


## Open and edit in Visual Studio Code

### Option A: Download the complete source
1. Open the repository's `build/hybrid-multipage` branch on GitHub.
2. Select the green **Code** button.
3. Choose **Download ZIP**.
4. Extract the ZIP on your Mac.
5. Open Visual Studio Code, choose **File → Open Folder**, and select the extracted `sproutwave-media-website-build-hybrid-multipage` folder.
6. Open `index.html` and use the Live Server extension, or run `python3 -m http.server 8000` in the integrated terminal and visit `http://localhost:8000`.

### Option B: Clone with Git
```bash
git clone --branch build/hybrid-multipage https://github.com/Mjhaymac/sproutwave-media-website.git
cd sproutwave-media-website
code .
```

### Main source files
- `index.html`: homepage
- `about.html`, `services.html`: company and service overview
- `service-*.html`: individual service pages
- `portfolio.html`, `case-study-otroli.html`: work and case study
- `insights.html`: insights/blog landing page
- `contact.html`, `project-enquiry.html`, `consultation.html`: lead generation journeys
- `client-portal.html`: client sign-in interface
- `styles.css`: responsive styling and visual system
- `script.js`: navigation, form submission and portal sign-in behaviour
- `config.js`: local Supabase configuration, keep real credentials out of public commits
- `supabase/schema.sql`: initial database schema

The site currently references selected images hosted on the original SproutWave Media website and image sources already used by that website. The image files are not duplicated into this repository. If you later move or rename the original media files, update their image URLs in the relevant HTML files.
