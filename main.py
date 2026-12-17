# 터미널에서 
# py -3.12 -m venv venv
# venv\Scripts\activate   ( 가상환경됨 )
# python -m pip list
# python -m pip install fastapi uvicorn 
# python -m pip install pymysql
# python -m pip list 

# ----------------- -------
# annotated-doc     0.0.7
# annotated-types   0.8.0
# anyio             4.16.0
# click             8.5.1
# fastapi           0.168.1
# h11               0.16.0
# idna              3.22
# opentelemetry-api 1.46.1
# pip               25.0.1
# pydantic          2.14.4
# pydantic_core     2.50.5
# PyMySQL           1.2.4
# starlette         1.10.0
# typing_extensions 4.16.0
# typing-inspection 0.4.5
# uvicorn           0.58.0



############################################################
# ctl I 눌러라   -> AI 코드


from fastapi import FastAPI

app = FastAPI(title="FastAPI Docker Test")


@app.get("/")
def read_root():
	return {"message": "FastAPI is running"}


@app.get("/api")
def read_api():
	return {"status": "ok"}

# uvicorn main:app --reload   실행 
# python -m pip list
# python -m pip freeze > requirements.txt 

# git add . 
# git commit -m initial 
# git config --global user.email 
# git config --global user.name
# git remote add origin 주소 
# git push 
# git push -u origin main 


