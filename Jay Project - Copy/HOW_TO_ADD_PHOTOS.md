# 📸 How to Add Photos to Your Quiz App

## ✅ Photos Already Added!

Your app now supports photos in two places:
1. **Header Logo** - Shows at the top of the app
2. **Question Images** - Photos that appear with quiz questions

---

## 🖼️ Using the Existing Photo

Your app already has a photo file: `48991f90e9a0eed6f972f7c310bdd3e0 (1).jpg`

This photo will:
- Be used as fallback if the icon doesn't load
- Can be used in quiz questions

---

## 📝 Adding Photos to Quiz Questions

To add a photo to a quiz question, just add an `image` field:

```javascript
{
  category: "Geography",
  q: "What is this landmark?",
  options: ["Eiffel Tower", "Statue of Liberty", "Big Ben", "Taj Mahal"],
  correct: 0,
  time: 20,
  image: "your-photo.jpg"  // ← Add this line!
}
```

---

## 🎨 Adding Your Own Photos

### Step 1: Add Photo Files
1. Copy your photo files (.jpg, .png) into the `Jay Project - Copy` folder
2. Make sure filenames don't have spaces (use underscores instead)
   - Good: `paris-landmark.jpg`
   - Bad: `paris landmark.jpg`

### Step 2: Use in Questions
Edit questions in the app's editor or add directly to the code:

```javascript
{
  category: "Science",
  q: "What animal is this?",
  options: ["Dog", "Cat", "Bird", "Fish"],
  correct: 1,
  image: "my-animal-photo.jpg"  // Your photo filename
}
```

### Step 3: Change Header Logo
To use your photo as the app logo, replace this line in quiz_standalone.html:

```html
<img src="icon-192.png" ... />
```

With:

```html
<img src="your-photo.jpg" ... />
```

---

## 📋 Supported Image Formats

- ✅ `.jpg` / `.jpeg`
- ✅ `.png`
- ✅ `.gif`
- ✅ `.webp`

---

## 💡 Tips

1. **Image Size**: Keep images under 1MB for faster loading
2. **Recommended Size**: 
   - Header logo: 192x192 pixels
   - Question images: max 500px width
3. **Location**: Put all images in the same folder as `quiz_standalone.html`
4. **File Names**: Use lowercase and avoid spaces

---

## 🎯 Example Questions with Photos

```javascript
// Question with photo
{
  category: "Geography",
  q: "What country's flag is this?",
  options: ["USA", "UK", "France", "Germany"],
  correct: 2,
  image: "france-flag.jpg"
}

// Question without photo (works as before)
{
  category: "Maths",
  q: "What is 5 + 3?",
  options: ["6", "7", "8", "9"],
  correct: 2
}
```

---

## 🔧 Troubleshooting

**Photo not showing?**
- Check filename matches exactly (case-sensitive)
- Make sure file is in the same folder
- Check browser console for errors (F12)

**Photo too large?**
- Resize images before adding
- Use online tools like TinyPNG.com

**Want multiple photos?**
- Just add the `image` field to any question!
- Each question can have its own photo

