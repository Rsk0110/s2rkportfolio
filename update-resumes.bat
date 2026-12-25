@echo off
rem Rebuilds every resume, the designed CV and the cover-letter template from the data in tools\, then publishes.
rem Your edits belong in tools\build_resumes.py (projects, skills, awards) and tools\build_jakes.py (experience, which projects each version shows).
cd /d "%~dp0"
echo Rebuilding resumes...
python tools\build_resumes.py || exit /b 1
python tools\build_jakes.py || exit /b 1
python tools\update_resumes.py || exit /b 1
python tools\build_cover_letter.py
git add resume index.html tools
git commit -m "Update resumes"
git push
echo.
echo Resumes updated. The live links show the new versions in about a minute.
