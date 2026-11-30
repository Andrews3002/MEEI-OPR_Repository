import os, zipfile

FILES = ["app.py", "wsgi.py", "models.py", "requirements.txt"]
DIRS = ["templates", "static"]

with zipfile.ZipFile("app.zip", "w", zipfile.ZIP_DEFLATED) as z:
    for f in FILES:
        z.write(f, f)
    for d in DIRS:
        for root, _, names in os.walk(d):
            for name in names:
                path = os.path.join(root, name)
                z.write(path, path.replace(os.sep, "/"))
print("created app.zip")