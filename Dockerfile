# 개발환경
FROM python:3.12

#작업환경
WORKDIR  /app

#작업디렉토리를 . 으로 표시 
COPY requirements.txt .  

RUN python -m pip install -r requirements.txt 

# working directory는 container 를 말함 . 
# 앞의 점은 모든 파일 뒤의 점은 워킹 디렉토리  -> 모든 파일 가져오면 문제가 되니 .dockerignore 를 만들어 놓음. 
COPY . .

#실행 명령어를 리스트로 하나씩 넣어야 함. 이때는 큰따옴표로만 해야 함. 
CMD ["uvicorn","main:app","--host","0.0.0.0","--port","8000"]


# 터미널에서 빌드하자
# docker build -t fastapi-test .       #. 현재 폴더  , 현재폴더에 있는 도커파일을 가지고 만들어라.. 

# 이제부터 위에 있는 명령어를 가지고 CD를 굽고 있는 것이다. image 굽고 있는 것임    . 버전 안쓰면 latest 

# 실행시켜야 하는데 그것을 컨테이너라고 함.     

# docker image ls


# 실행하는것을 컨테이너를 실행한다고 함. 
# docker run -d --name aaa -p 8000:8000 fastapi-test    -> 실행


# 브라우저에서 localhost:8000 을 치면 --> 캐슁되면 이전께 보임. 케슁을 지워야 함. 
# 브라우저에서 localhost:8000을 다시 치면 container 가 실행되고 gui 프로그램에서 container 치고 보면 내가 만든 것이 보임. 
# 브라우저에서 보임 .

# 도커허브 가자 
# 회원 가입 후 docker hub로 가자 

# docker login    -> 경로 나오면 복사  -> 브라우저에서 넣고 열고 -> confirm  -> login succeeded 가 나옴. 

# docker tag fastapi-test:latest 인데 latest 안써도 됨 
# docker tag fastapi-test mbcayolo/fastapi-test 

# 이거 하면 image 가 하나 더 생김
# docker image ls 로 확인해 보면 두개가 보임. 하나는 내부 , 하나는 외부

# docker push mbcayolo/fastapi -test 
# 이거 하면 docker hub로 올라감. 
# 끝나면 docker hub에서 보면 올라간게 보임. 


# 아마존으로 가자 , AWS 에 계정하나 다시 파라.  계정생성으로 파라.( signin with mail)
# 콘솔 로그인 
# 루트 계정  -> 로그인 

# 인스턴스 시작 
# 이름 fastapi-test  , ubuntu , 인스턴스 유형 1Gib , 키 : RSA - .PEM  , 네트워크 ssh, https , http, 8G 
# 인스턴스 보기  , 체크하고 연결,  웹브라우저에서 연결, 연결 , 이제 리눅스 창으로 옴
# 보안그룹 -> 인바운드 규칙 -> 8000, ipv, 0.0.0.0

# 0. 도커 설치
# $ curl -fsSL https://get.docker.com | sh    # 도커 엔지만 설치 , 도커 데스크탑이 아님. 


# # 1. 도커 이미지 다운로드 ( docker hub 저장소가 private 이면 docker login 선행 ) 
# $ sudo docker pull <YOUR_DOCKER_ID>/fastapi-test

# sudo docker image ls


# # 2. 컨테이너 백그라운드 실행 (FastAPI 기본 포트인 8000 기준)
# $ sudo docker run -d -p 8000:8000 --name fastapi-app <YOUR_DOCKER_ID>/fastapi-test
# $ sudo docker run -d -p 8000:8000 --name aaa mbcayolo/fastapi-app 


# # 3. 웹브라우저에서 aws ec2 IP or 도메인 주소로 접속 port번호는 :8000

# 54.206.4.47:8000 , 54.206.4.47:8000/api 를 브라우저에 넣으면 실행화면이 보임. 
