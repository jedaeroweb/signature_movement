AuthenticationProvider.create!(name: 'kakao')
AuthenticationProvider.create!(name: 'twitter')
AuthenticationProvider.create!(name: 'google_oauth2')
AuthenticationProvider.create!(name: 'apple')
AuthenticationProvider.create!(name: 'facebook')
AuthenticationProvider.create!(name: 'naver')
AuthenticationProvider.create!(name: 'github')

# 서명한 회원. [id, 가입일, 이름, 이메일, 한마디]
# :sample 은 화면 확인용으로 지어낸 서명이라 실제 서명 수에 섞이지 않도록 운영 서버에는 넣지 않는다.
# 아래 글들이 회원 id를 가리키므로 id를 바꾸면 user_id도 함께 고쳐야 한다.
signers = [
  [1, '2014-08-01 10:15:20', '잠자는-사자', 'admin@jedaeroweb.co.kr', '살인자 은행 망해라!!'],
  [2, '2015-09-27 12:25:41', '첫서명', 'sample001@example.com', '조용히 서명하고 갑니다.', :sample],
  [3, '2016-01-17 11:23:37', '한숨만', 'sample002@example.com', '창구에서 한 시간 기다리다 그냥 나왔습니다.', :sample],
  [4, '2016-05-26 14:02:05', '바람개비', 'sample003@example.com', '고객이 먼저인 은행이 되기 전까지는 안 갑니다.', :sample],
  [5, '2016-11-01 05:22:32', '폭탄테러', 'user1@jedaeroweb.co.kr', '폭파하고 싶다!!'],
  [6, '2016-11-01 09:14:04', '박도현', 'sample004@example.com', '상담원 연결이 이렇게 어려운 줄 몰랐네요', :sample],
  [7, '2016-11-01 12:51:35', '은행유목민', 'sample005@example.com', '다른 은행으로 다 옮겼습니다. 속이 시원하네요', :sample],
  [8, '2016-11-01 17:22:32', '나야나', 'user2@jedaeroweb.co.kr', '개 짜증나는 은행'],
  [9, '2016-11-02 05:33:52', '이서진', 'sample006@example.com', '대출 상담 갔다가 기분만 상했습니다.', :sample],
  [10, '2016-11-02 19:07:14', '돌아선고객', 'sample007@example.com', '20년 거래했는데 이제 끝입니다.', :sample],
  [11, '2016-11-03 07:22:32', '좋네요', 'user3@jedaeroweb.co.kr', '진짜 빨리 망해라'],
  [12, '2016-11-04 14:37:37', '최민재', 'sample008@example.com', '앱 깔다가 하루 다 갔네요', :sample],
  [13, '2016-11-06 00:36:36', '동전지갑', 'sample009@example.com', '잔돈 바꾸러 갔다가 눈치만 봤습니다.', :sample],
  [14, '2016-11-06 23:22:32', '나두 가입', 'user4@jedaeroweb.co.kr', '서민한테는 대출 안해주는 은행'],
  [15, '2016-11-08 08:23:03', '봄날', 'sample010@example.com', '친절이라는 말을 모르는 곳 같아요', :sample],
  [16, '2016-11-09 22:14:02', '강태윤', 'sample011@example.com', '서류를 세 번이나 다시 떼 오라네요', :sample],
  [17, '2016-11-10 22:22:32', '정윤길', 'user5@jedaeroweb.co.kr', '18!! 개같은 새끼들'],
  [18, '2016-11-12 23:44:08', '월급쟁이', 'sample012@example.com', '월급통장부터 바꿨습니다.', :sample],
  [19, '2016-11-14 17:19:09', '한소희망', 'sample013@example.com', '작은 힘이지만 보탭니다.', :sample],
  [20, '2016-11-16 22:22:32', '나도하', 'user6@jedaeroweb.co.kr', '국민?? 개새끼들'],
  [21, '2016-11-19 17:35:52', '번호표', 'sample014@example.com', '번호표 뽑고 책 한 권 다 읽었습니다.', :sample],
  [22, '2016-11-21 11:37:36', '윤재호', 'sample015@example.com', '수수료는 왜 이렇게 많이 떼가나요', :sample],
  [23, '2016-11-23 11:22:32', '개새끼들', 'user7@jedaeroweb.co.kr', '저도 국민은행이라면 치가 떨립니다. 이런 좋은 사이트가 있었네요.'],
  [24, '2016-11-26 19:06:35', '골목대장', 'sample016@example.com', '동네 지점 없애더니 이제 어디로 가라는 건지', :sample],
  [25, '2016-11-29 09:39:13', '송지아', 'sample017@example.com', '어머니가 창구에서 무시당하고 오셨어요. 화가 납니다.', :sample],
  [26, '2016-12-01 15:22:32', '김영식', 'user8@jedaeroweb.co.kr', '할말없는 개새끼들'],
  [27, '2016-12-01 15:42:34', '그만좀해', 'sample018@example.com', '카드 권유 전화 좀 그만하세요', :sample],
  [28, '2016-12-01 16:01:20', '임도윤', 'sample019@example.com', '설명도 없이 안 된다는 말만 합니다.', :sample],
  [29, '2016-12-01 16:22:32', '닭잡자', 'user9@jedaeroweb.co.kr', '닭같은 국민은행'],
  [30, '2016-12-03 01:40:59', '느린우체통', 'sample020@example.com', '민원 넣었더니 답변이 한 달 걸렸습니다.', :sample],
  [31, '2016-12-04 11:20:19', '고구마', 'sample021@example.com', '답답해서 고구마 백 개 먹은 기분입니다.', :sample],
  [32, '2016-12-05 22:01:12', 'KB망해라', 'user10@jedaeroweb.co.kr', '빨리 망했으면 좋겠습니다.'],
  [33, '2016-12-07 00:03:11', '배수진', 'sample022@example.com', '적금 만기 찾으러 갔다가 보험 설명만 듣고 왔네요', :sample],
  [34, '2016-12-08 12:33:15', '새벽달', 'sample023@example.com', '늦게나마 서명합니다.', :sample],
  [35, '2016-12-09 15:22:36', '폭탄테러', 'user11@jedaeroweb.co.kr', '폭파하고 싶다!!'],
  [36, '2016-12-09 23:33:19', '신우진', 'sample024@example.com', '자영업자한테는 문턱이 너무 높아요', :sample],
  [37, '2016-12-10 12:10:56', '안녕국민', 'sample025@example.com', '통장 해지하고 왔습니다. 안녕히 계세요', :sample],
  [38, '2016-12-10 22:22:56', '욕나옴', 'user12@jedaeroweb.co.kr', '18진 짜 욕밖에 안옴'],
  [39, '2016-12-12 03:34:28', '구름빵', 'sample026@example.com', '아이 통장 하나 만드는데 이렇게 힘들 일인가요', :sample],
  [40, '2016-12-13 10:21:04', '조현서', 'sample027@example.com', '물어보면 다 본점에 문의하라고 하네요', :sample],
  [41, '2016-12-14 21:22:23', '김진', 'user13@jedaeroweb.co.kr', '저도 힘을 보태고 싶어요'],
  [42, '2016-12-14 22:11:26', '지나가다', 'sample028@example.com', '지나가다 공감해서 서명합니다.', :sample],
  [43, '2016-12-14 23:12:21', '류하준', 'sample029@example.com', '신용점수 멀쩡한데 이유도 모르고 거절당했습니다.', :sample],
  [44, '2016-12-15 00:22:44', '나영수', 'user14@jedaeroweb.co.kr', '서민한테는 대출 안해주는 은행'],
  [45, '2016-12-15 05:53:31', '커피한잔', 'sample030@example.com', '커피 한 잔 값도 안 되는 이자 잘 받았습니다.', :sample],
  [46, '2016-12-15 13:26:42', '문채영', 'sample031@example.com', '불친절해서 두 번 다시 안 갑니다.', :sample],
  [47, '2016-12-15 20:22:25', '예은', 'user15@jedaeroweb.co.kr', '불친절의 대명사'],
  [48, '2016-12-17 02:55:35', '참다참다', 'sample032@example.com', '참다 참다 글 남깁니다.', :sample],
  [49, '2016-12-19 03:13:56', '장시우', 'sample033@example.com', '점심시간에 가면 창구가 하나만 열려 있어요', :sample],
  [50, '2016-12-20 16:32:12', '홍이', 'user16@jedaeroweb.co.kr', '18,망해라'],
  [51, '2016-12-20 19:25:21', '호박고구마', 'sample034@example.com', '주거래 은행이라고 해주는 게 하나도 없네요', :sample],
  [52, '2016-12-20 21:46:38', '노은재', 'sample035@example.com', '고객센터 음성 안내만 십 분 들었습니다.', :sample],
  [53, '2016-12-21 00:01:03', '오영민', 'user17@jedaeroweb.co.kr', '서민한테는 대출 안해주네요'],
  [54, '2016-12-21 15:43:51', '뚜벅이', 'sample036@example.com', '버스 타고 갔더니 그 업무는 다른 지점이라네요', :sample],
  [55, '2016-12-22 07:08:53', '권지후', 'sample037@example.com', '기다리는 사람은 생각도 안 하는 것 같아요', :sample],
  [56, '2016-12-22 23:12:35', '지영이', 'user18@jedaeroweb.co.kr', '사실 망한곳인데 세금으로 살린데지요'],
  [57, '2016-12-24 00:28:17', '소금빵', 'sample038@example.com', '앱 업데이트 할 때마다 더 불편해져요', :sample],
  [58, '2016-12-25 14:13:42', '황보람', 'sample039@example.com', '친구 소개로 왔습니다. 응원합니다.', :sample],
  [59, '2016-12-26 22:21:11', '저도가입', 'user19@jedaeroweb.co.kr', '대출 안되면 안된다하지, 왜 사람 기다리게 하는거야??'],
  [60, '2016-12-28 11:52:46', '하얀운동화', 'sample040@example.com', '인증서 때문에 포기했습니다.', :sample],
  [61, '2016-12-31 03:04:41', '서다인', 'sample041@example.com', '말투부터 고쳤으면 좋겠습니다.', :sample],
  [62, '2017-01-01 22:12:04', '망해라', 'user20@jedaeroweb.co.kr', '망하기만을 기도합니다.'],
  [63, '2017-01-02 22:26:43', '구독취소', 'sample042@example.com', '이런 건 구독 취소가 안 되나요', :sample],
  [64, '2017-01-04 00:37:18', '전유찬', 'sample043@example.com', '전세대출 알아보다가 지쳤습니다.', :sample],
  [65, '2017-01-04 20:11:51', '정유한', 'user21@jedaeroweb.co.kr', '하...  할 말을 잊었습니다....'],
  [66, '2017-01-05 13:38:56', '퇴근하고싶다', 'sample044@example.com', '은행 일 보려고 연차를 써야 하는 게 말이 되나요', :sample],
  [67, '2017-01-06 04:59:01', '남궁민서', 'sample045@example.com', '부모님 세대는 앱도 어려운데 지점은 줄고 걱정입니다.', :sample],
  [68, '2017-01-06 19:23:41', '현이', 'user22@jedaeroweb.co.kr', '진짜 불친절 하더라고요'],
  [69, '2017-01-07 13:54:22', '솔직후기', 'sample046@example.com', '별점 한 개도 아깝습니다.', :sample],
  [70, '2017-01-07 23:13:07', '유건우', 'sample047@example.com', '같은 질문에 직원마다 답이 다릅니다.', :sample],
  [71, '2017-01-08 16:55:29', '저도 동참', 'user23@jedaeroweb.co.kr', '망해라'],
  [72, '2017-01-10 14:49:18', '감자탕', 'sample048@example.com', '생각만 해도 속이 끓습니다.', :sample],
  [73, '2017-01-12 15:25:25', '백승아', 'sample049@example.com', '해지 방어만 열심히 하네요', :sample],
  [74, '2017-01-15 11:53:21', '몰라요', 'user24@jedaeroweb.co.kr', '서민한테는 대출 안해주는 은행'],
  [75, '2017-01-16 18:49:31', '옆동네주민', 'sample050@example.com', '옆 은행은 십 분이면 끝나는 일이었습니다.', :sample],
  [76, '2017-01-17 09:42:28', '심재윤', 'sample051@example.com', '고객을 호구로 아는 것 같아요', :sample],
  [77, '2017-01-18 16:40:12', '정길수', 'user25@jedaeroweb.co.kr', '내 개인정보 털린곳'],
  [78, '2017-01-19 17:55:17', '초록우산', 'sample052@example.com', '비 올 때 우산 뺏는 은행이라는 말이 딱이네요', :sample],
  [79, '2017-01-21 02:54:52', '양지원', 'sample053@example.com', '이제라도 이런 곳을 알게 되어 다행입니다.', :sample],
  [80, '2017-01-22 00:22:32', '정나리', 'user26@jedaeroweb.co.kr', '정말 욕도 지치는 곳입니다.'],
  [81, '2017-01-22 14:42:35', '돼지저금통', 'sample054@example.com', '돼지저금통이 더 믿음직합니다.', :sample],
  [82, '2017-01-23 04:25:26', '허준영', 'sample055@example.com', '사과 한마디면 되는 걸 끝까지 안 하네요', :sample],
  [83, '2017-01-23 20:55:45', '이하윤', 'user27@jedaeroweb.co.kr', '국민은행 거래안한지 오래 됐지만 지금도 꼴보기도 싫네요'],
  [84, '2017-01-25 03:42:43', '민트초코', 'sample056@example.com', '호불호 없이 불호입니다.', :sample],
  [85, '2017-01-26 03:11:14', '곽민지', 'sample057@example.com', '첫 직장 월급통장이었는데 정이 다 떨어졌어요', :sample],
  [86, '2017-01-26 23:11:15', '김이현', 'user28@jedaeroweb.co.kr', '개새끼들'],
  [87, '2017-01-27 10:17:11', '잔액부족', 'sample058@example.com', '잔액도 부족하고 인내심도 부족합니다.', :sample],
  [88, '2017-01-27 23:44:42', '석지훈', 'sample059@example.com', '기업이 커질수록 고객은 안 보이나 봅니다.', :sample],
  [89, '2017-01-28 15:31:42', '조성운', 'user29@jedaeroweb.co.kr', '짜증, 욕밖에 안나오는 곳'],
  [90, '2017-01-29 14:53:31', '파란하늘', 'sample060@example.com', '더 나은 은행이 많아졌으면 합니다.', :sample],
  [91, '2017-01-31 01:53:11', '도하린', 'sample061@example.com', '금리 안내가 처음이랑 달라서 당황했습니다.', :sample],
  [92, '2017-02-01 00:22:32', '정윤성', 'user30@jedaeroweb.co.kr', '진짜 고객을 뭘로 보는곳인지 모르겠네요'],
  [93, '2017-02-02 03:53:00', '빈손', 'sample062@example.com', '상담만 세 번, 결과는 빈손입니다.', :sample],
  [94, '2017-02-03 09:16:34', '변성민', 'sample063@example.com', '바뀔 때까지 응원합니다.', :sample],
  [95, '2017-02-04 22:01:12', '죽일놈들', 'user31@jedaeroweb.co.kr', '서민들에게 대출해주긴 하는건지 모를 개같은 은행'],
  [96, '2017-06-04 18:08:44', '일요일오후', 'sample064@example.com', '해외에서 카드가 막혔는데 연락이 안 되더라고요', :sample],
  [97, '2017-11-10 09:29:57', '주예린', 'sample065@example.com', '작은 글씨로 써 놓으면 누가 읽나요', :sample],
  [98, '2018-03-18 20:25:25', '단골이었음', 'sample066@example.com', '한때는 단골이었습니다.', :sample],
  [99, '2018-06-23 23:40:25', '탁현우', 'sample067@example.com', '소상공인 대출 문의했다가 한숨만 쉬고 왔습니다.', :sample],
  [100, '2018-10-08 10:13:28', '별사탕', 'sample068@example.com', '친절한 은행에서 거래하고 싶어요', :sample],
  [101, '2019-02-19 18:38:03', '표지민', 'sample069@example.com', '아직도 종이 서류를 이렇게 많이 쓰나요', :sample],
  [102, '2019-06-23 12:34:06', '텅빈통장', 'sample070@example.com', '통장이 비어도 여기는 안 갑니다.', :sample],
  [103, '2019-12-22 08:04:55', '채은우산', 'sample071@example.com', '가족 모두 다른 은행으로 옮겼습니다.', :sample],
  [104, '2020-03-11 20:09:40', '기다림', 'sample072@example.com', '기다리라고 해놓고 연락이 없네요', :sample],
  [105, '2020-07-20 19:38:23', '우지호', 'sample073@example.com', '고객 의견은 어디서 듣고 있는 건가요', :sample],
  [106, '2020-12-08 11:54:31', '붕어빵', 'sample074@example.com', '불만 글이 다 비슷비슷하네요. 저도 같은 경험입니다.', :sample],
  [107, '2021-05-18 22:30:30', '국승현', 'sample075@example.com', '자동이체 바꾸는 게 귀찮아도 옮길 만했습니다.', :sample],
  [108, '2021-08-10 12:06:47', '무지개떡', 'sample076@example.com', '이름만 국민이지 국민 생각은 안 하네요', :sample],
  [109, '2021-12-18 16:30:53', '엄지윤', 'sample077@example.com', '장애인 편의시설부터 챙겨 주세요', :sample],
  [110, '2022-05-17 08:13:33', '나무늘보', 'sample078@example.com', '나무늘보도 이것보다는 빠르겠습니다.', :sample],
  [111, '2022-09-01 08:48:33', '길하람', 'sample079@example.com', '창구 직원보다 정책이 문제라고 생각합니다.', :sample],
  [112, '2023-01-02 10:44:54', '종이비행기', 'sample080@example.com', '할머니 모시고 갔다가 앱으로 하라는 말만 들었습니다.', :sample],
  [113, '2023-05-08 19:58:10', '방서윤', 'sample081@example.com', '바꿔야 바뀝니다. 서명합니다.', :sample],
  [114, '2023-09-18 15:34:34', '오늘도대기', 'sample082@example.com', '대기 인원 서른 명, 창구는 두 개', :sample],
  [115, '2024-02-20 18:40:14', '마지막경고', 'sample083@example.com', '이번이 마지막 거래입니다.', :sample],
  [116, '2024-06-16 14:51:15', '진하율', 'sample084@example.com', '첫 거래부터 실망했습니다.', :sample],
  [117, '2024-11-04 15:12:33', '두부조림', 'sample085@example.com', '이자는 천천히, 수수료는 빠르게', :sample],
  [118, '2025-02-19 08:01:50', '금해솔', 'sample086@example.com', '상품 권유 말고 필요한 업무부터 해 주세요', :sample],
  [119, '2025-06-13 16:12:44', '민들레', 'sample087@example.com', '작은 목소리도 모이면 커진다고 믿습니다.', :sample],
  [120, '2025-11-09 19:28:51', '여름비', 'sample088@example.com', '오래 걸려도 꼭 바뀌었으면 좋겠습니다.', :sample],
]

signers.each do |id, created_at, name, email, description, sample|
  next if sample && Rails.env.production?

  user = User.new(id: id, name: name, email: email, password: 'a12345', password_confirmation: 'a12345', description: description, created_at: created_at, updated_at: created_at)

  if id == 1
    user.admin = true
    user.user_pictures.build(picture: File.open(Rails.root.join("public", "images", "lovely_dog.jpg")))
  end

  user.save!
end


Article.create!(:title=>'국부유출의 최고가 되겠습니다.',:url=>'http://media.daum.net/economic/finance/newsview?newsid=20131127034103604',:description=>'국민의 돈을 모아서
국부유출의 최고의 은행이 되겠습니다.~~
뭐 망해도 다시 세금으로 살려줄꺼지요?',:created_at=>10.year.ago)
Article.create!(:title=>'횡령 직원은 우리의 자랑입니다.',:url=>'http://media.daum.net/economic/finance/newsview?newsid=20131128033706474',:description=>'횡령의 최고의 직원들을 키우는것으 우리의 목표입니다,
세금은 먼저 먹는게 임자~ 망하면 세금 투입해줘요~~',:created_at=>10.year.ago)
Article.create!(:title=>'이새끼들 또 돈풀었나?, 듣보잡 언론에도 돈 많이 푸나보네요',:url=>'http://media.daum.net/economic/finance/newsview?newsid=20131202062504190',:description=>'머니 투데이? 개세들 살인자-은행에 돈 받았나보네',:created_at=>10.year.ago)
Article.create!(:title=>'횡령과 비리는 KB전문분야',:url=>'http://media.daum.net/economic/others/newsview?newsid=20131202150206737',:description=>'ㅋㅋㅋ 이번엔 걸렸네?',:created_at=>10.year.ago)
Article.create!(:title=>'ㅋㅋㅋ 미친놈들 이게 사과로 될일이냐?',:url=>'https://omoney.kbstar.com/quics?page=C018592&bbsMode=view&articleId=8580',:description=>'니들이 그렇지 뭐',:created_at=>10.year.ago)
Article.create!(:title=>'앱을 몇개 깔아야 되는건가요? 뫼비우스의띠 앱 KB',:url=> 'https://weekly.cnbnews.com/news/article.html?no=139122',:description=>'이놈들은 이정도면 사용자들 일부러 골탕먹는거 즐기는거지??',:created_at=>2.year.ago)
Article.create!(:title=>'이새끼들 하는짓은 언제나 이런짓',:url=>'https://www.youtube.com/watch?v=h42e5Er2uMc',:description=>'어휴..... 욕도 안나온다',:created_at=>15.day.ago)
Article.create!(:title=>'KB쓰다가는 대규모 손실날수도 있어요',:url=>'https://www.youtube.com/watch?v=tKmB__zHJPg',:description=>'언제나 망하는 시스템 만드는 KB로 증권거래한다고요??!!',:created_at=>10.day.ago)
Article.create!(:title=>'이런 기사는 나오지도 않네??',:url=>'https://www.newstopkorea.com/news/articleView.html?idxno=40205',:description=>'언제나 돈 날려먹는 KB은행, 이런 사고들 국내 언론에 잘 안나와요',:created_at=>5.day.ago)


ReportCategory.create!(:id=>1,:title=>'불친절')
ReportCategory.create!(:id=>2,:title=>'대출거부')
ReportCategory.create!(:id=>3,:title=>'강매')
ReportCategory.create!(:id=>4,:title=>'비리,횡령')
ReportCategory.create!(:id=>5,:title=>'횡포')
ReportCategory.create!(:id=>6,:title=>'기타')

# 피해신고. id와 작성일이 같은 순서가 되도록 맞춰 두었다.
# production?이 붙은 글은 화면 확인용으로 지어낸 글이라 운영 서버에는 넣지 않는다.
Report.create!(:id=>1,:user_id=>1,:report_category_id=>1,:title=>'진짜 이놈들은 고객을 뭘로 보는건지?',:default_view_count=>156,:created_at=>'2016-08-02 18:49:49',:updated_at=>'2016-08-02 18:49:49',
content: '짜증 가득한 표정보면 정말 주먹이 우네요
그냥 얼굴 때리고 싶은거 참느냐고 혼났어요
인내심을 길러주는 우리의 살인은행')

Report.create!(:id=>2,:user_id=>1,:report_category_id=>6,:title=>'미친놈들 지랄하네 ㅋㅋㅋㅋㅋ',:default_view_count=>158,:created_at=>'2016-08-04 18:51:23',:updated_at=>'2016-08-04 18:51:23',
content: '연거푸 사고치더니 살인은행 홈페이지에 사과문 또 떳네요
사과문으로 공지사항 게시판 도배할 기세!! ㅋㅋㅋ
니들은 개과천선 할 수없어
그냥 지금 해체가 답이야!!!')

Report.create!(:id=>3,:user_id=>3,:report_category_id=>1,:title=>'창구에서 한 시간, 결국 그냥 나왔습니다',:default_view_count=>143,:created_at=>'2016-09-13 14:27:08',:updated_at=>'2016-09-13 14:27:08',
content: '점심시간에 잠깐 나와서 번호표를 뽑았는데 앞에 스무 명이 넘게 있었습니다.
창구는 다섯 개인데 문 연 곳은 두 개뿐이더라고요.
한 시간을 기다리다가 회사에 들어가야 해서 그냥 나왔습니다.
얼마나 걸리는지 물어봐도 "기다리셔야 돼요" 한마디가 끝이네요.
통장 정리 하나 하려고 연차를 써야 하는 건가요?') unless Rails.env.production?

Report.create!(:id=>4,:user_id=>1,:report_category_id=>6,:title=>'농협도 살인은행 못지않네요',:default_view_count=>159,:created_at=>'2016-10-04 18:51:23',:updated_at=>'2016-10-04 18:51:23',
content: '이전 회사에서 월급통장 농협에서 만들라고 해서 만들러 갔는데
이 미친놈들이 고객은 무슨 보이스 피싱 하수인(대포통장 만들러온 사람) 취급하네요?
보안 개떡같아서 털린것은 지네면서 보안 강화한다고 하는 짓이 이런거... 참 답안나오네
막상 대포통장 만들러온 놈들 가리지도 못할 개떡같은 질문들과 태도
고객 기분 더럽게 하는게 보안강화냐??  역시 살인은행처럼 배때지 부른놈들이라 하는짓도 비슷하네요
그자리에서 폭발시켰어야되는데 참고 통장 만들고 나온 나에게도 화가 나네요, 내가 왜 그랬지??
그래 고객 기분 더럽게 해서 보안 강화 되었습니까? 이 개같은 NH놈들아!!!!
국민은행 망하면 안티NH 운동을 시작해야 겠다고 마음먹게 되었습니다.')

Report.create!(:id=>5,:user_id=>16,:report_category_id=>5,:title=>'서류를 세 번이나 다시 떼 오라네요',:default_view_count=>151,:created_at=>'2016-11-19 11:06:41',:updated_at=>'2016-11-19 11:06:41',
content: '필요한 서류를 전화로 미리 물어보고 갔습니다.
그런데 창구에서는 한 장이 빠졌다고 다시 떼 오라고 합니다.
떼 갔더니 이번에는 발급일이 오래됐다고 하고, 세 번째는 다른 직원이 또 다른 서류를 말하네요.
처음부터 한 번에 알려주면 될 일 아닌가요?
하루를 통째로 날리고 미안하다는 말은 한마디도 못 들었습니다.') unless Rails.env.production?

Report.create!(:id=>6,:user_id=>89,:report_category_id=>6,:title=>'대출 거부,참 화나네요 ',:default_view_count=>159,:created_at=>'2016-12-04 18:51:23',:updated_at=>'2016-12-04 18:51:23',
content: '거의 10년 넘게 국민은행을 주거래 은행으로 사용했습니다.
대출 받을일이 없어서 별 신경은 안 썻지만 거래량도 상당하고 신용도 충분할것이라고 생각했습니다.
그러던중 돈이 필요한 일이 생겨서 대출을 받으러 갔는데....
불친절한 기계적인 처리, 그래도 될 것 같이 기다려 보라고 하더니 결론은 거부
그럼 빨리좀 거부하던가, 될 것 같이 참 오래 기다리게도 하네요
그래서 별 실적없던 다른 은행으로 갔더니 친절하게 이야기 해주는것부터가 감동이네요
잠시만 기다리라고 하더니 진짜 잠시 후 "그 동안의 거래가 적어서 전부는 안되고 신청액의 절반 정도는 가능합니다."
아!! 국민은행의 절반만 썼어도 전부 대출 가능했을 것 같은 느낌이였습니다.
아무생각없이 국민은행만 썼던 저의 문제였습니다.
대출 받고 집에 와서 국민은행에 있던  돈 전부 이체하고 통장하고 카드 가위로 갈갈이 찢어 버렸습니다.')

Report.create!(:id=>7,:user_id=>33,:report_category_id=>3,:title=>'적금 만기 찾으러 갔다가 보험 설명만 들었습니다',:default_view_count=>147,:created_at=>'2017-01-10 16:38:52',:updated_at=>'2017-01-10 16:38:52',
content: '적금 만기가 돼서 돈 찾으러 갔는데 바로 주지 않고 상담실로 데려가네요.
그러더니 삼십 분 동안 보험 상품 설명을 합니다.
필요 없다고 여러 번 말했는데도 계속 좋은 상품이라고만 하더라고요.
내 돈 찾으러 갔는데 왜 눈치를 보고 나와야 하는지 모르겠습니다.') unless Rails.env.production?

Report.create!(:id=>8,:user_id=>92,:report_category_id=>5,:title=>'여권되는건데 왜 개고생시켜??',:default_view_count=>139,:created_at=>'2017-03-04 18:51:23',:updated_at=>'2017-03-04 18:51:23',
content: '날 더운날, 인터넷 뱅킹 비번 한계 이상으로 틀려서 풀려고 국민은행에 갔습니다.
마침 주민등록증이 없어서 여권을 가지고 갔습니다.
내 차례가 되자 이야기 하고 처리받으려고 하는데 여권으로 안된다고 하면서 말하는 띠꺼운 표정은 아직도 기억에 남네요.
여권 왜 안되냐고 하니, 씹듯이 대답안하고 주민등록증이나 등본으로 가져오라고 하네요.
여권으로 되는 걸로 알고 있는데  진짜 짜증나더라고요.
도로 집까지 땀 뻘뻘흘리며 와서 인터넷으로 등본띠어서 다시 땀 뻘뻘 흘리며 오니 정말 부들부들 분노가 폭팔하려고 하더라고요.
던지듯이 등본내고 처리받았는데 생각할수록 열받네요')

Report.create!(:id=>9,:user_id=>95,:report_category_id=>5,:title=>'참 어이가 없는 현금서비스 이율',:default_view_count=>139,:created_at=>'2017-04-04 18:51:23',:updated_at=>'2017-04-04 18:51:23',
content: '현금서비스라는게 이자가 비싸고 안 쓸수록 좋은건지는 모두알지만
막상 급전이 필요할때는 울며 겨자먹기로 이용을 하게됩니다.
제가 최초고 만든게 국민카드이고 그 후 부터 연체없이 꾸준히 잘 사용해왔었습니다.
그러다가 중간중간 어쩌다 현금서비스를 이용하는데 정말 살떨리는 이율이였습니다. <= 이건 뭐 사채랑 다를것이 없습니다.
국민카드만 있다보니 현금서비스는 다 이런가 보다 했지요.
그러다 다른카드 만들어서 보니 신규임에도 이율이 잘하면 거의 반값될 수준!!!
참 바보도 이런 바보가 없지요??  다른분들은 이렇게 당하지 않았으면 좋겠습니다.')

Report.create!(:id=>10,:user_id=>99,:report_category_id=>2,:title=>'소상공인 대출, 된다고 하더니 결국 거절',:default_view_count=>138,:created_at=>'2018-07-02 13:15:29',:updated_at=>'2018-07-02 13:15:29',
content: '작은 가게를 하고 있습니다.
상담할 때는 조건이 괜찮다고 하길래 서류를 전부 준비해서 냈습니다.
이 주가 지나도 연락이 없어서 전화했더니 그제서야 안 된다고 합니다.
이유를 물어보니 내부 기준이라는 말만 하네요.
안 되면 빨리 알려줘야 다른 데라도 알아볼 것 아닙니까.') unless Rails.env.production?

Report.create!(:id=>11,:user_id=>96,:report_category_id=>6,:title=>'해외에서 카드가 막혔는데 연락이 안 됩니다',:default_view_count=>129,:created_at=>'2019-10-06 21:44:17',:updated_at=>'2019-10-06 21:44:17',
content: '여행 가서 숙소비 결제하려는데 카드가 갑자기 막혔습니다.
고객센터에 전화했더니 안내 음성만 계속 나오고 상담원 연결이 안 되네요.
국제전화 요금만 잔뜩 나왔습니다.
다행히 다른 카드가 있어서 넘어갔지, 하나만 들고 갔으면 어쩔 뻔했나요?
여행 가시는 분들은 꼭 다른 카드도 챙기세요.') unless Rails.env.production?

Report.create!(:id=>12,:user_id=>105,:report_category_id=>1,:title=>'상담원마다 말이 다릅니다',:default_view_count=>134,:created_at=>'2021-03-23 10:52:36',:updated_at=>'2021-03-23 10:52:36',
content: '같은 내용을 세 번 전화해서 물어봤는데 세 번 다 답이 다릅니다.
첫 번째는 된다, 두 번째는 안 된다, 세 번째는 지점에 가보라네요.
지점에 갔더니 고객센터에 물어보랍니다 ㅋㅋㅋ
서로 떠넘기기만 하고 책임지는 사람은 아무도 없네요.') unless Rails.env.production?

Report.create!(:id=>13,:user_id=>110,:report_category_id=>6,:title=>'업데이트 할 때마다 더 느려지는 앱',:default_view_count=>126,:created_at=>'2022-06-14 19:20:03',:updated_at=>'2022-06-14 19:20:03',
content: '이체 한 번 하려고 앱을 켜면 업데이트부터 하라고 합니다.
업데이트 끝나면 보안 프로그램, 그 다음은 인증서 다시 등록.
겨우 들어가면 광고 창이 먼저 뜨네요.
급하게 보낼 돈이 있었는데 이십 분이 걸렸습니다.
새 기능 말고 있는 거나 제대로 돌아가게 해 주세요.') unless Rails.env.production?

Report.create!(:id=>14,:user_id=>112,:report_category_id=>1,:title=>'할머니한테 앱으로 하라니요',:default_view_count=>142,:created_at=>'2023-09-05 15:33:48',:updated_at=>'2023-09-05 15:33:48',
content: '할머니 모시고 집 근처 지점에 갔더니 없어졌더라고요.
버스 타고 다른 지점까지 갔는데 간단한 업무는 앱으로 하시라고 합니다.
여든이 넘으신 분이 스마트폰으로 어떻게 하나요?
큰 소리로 다시 설명해 달라고 하니 한숨부터 쉬네요.
할머니가 괜히 미안해하시는데 정말 속상했습니다.') unless Rails.env.production?

Report.create!(:id=>15,:user_id=>41,:report_category_id=>5,:title=>'이놈들은 앱을 사용자 열받게 하려고 만든게 틀림없음',:default_view_count=>139,:created_at=>'2024-08-12 18:51:23',:updated_at=>'2024-08-12 18:51:23',
content: '앱만드는 걸로 장난치나??? 진짜
대체 앱이 몇개 인거??
이 앱으로 뭐 할라 그려면 저거 다운 받으라고 하고
그거 다운 받아서 뭐 할라그럼 또 다른거 다운 받아야 된데...  미친~!!!
앱 만드는걸로 뭐 또 횡령 하는 건 수가 있는건가??
아니면 사용자 열받는거 즐기려고 이렇게 하는건지??
정말 미친 은행이 아닐 수 없다
')

Report.create!(:id=>16,:user_id=>118,:report_category_id=>3,:title=>'카드 안 만들면 안 될 것처럼 말하네요',:default_view_count=>131,:created_at=>'2025-03-11 12:08:25',:updated_at=>'2025-03-11 12:08:25',
content: '통장 하나 만들러 갔는데 신용카드부터 권합니다.
필요 없다고 하니 같이 만들어야 처리가 편하다는 식으로 말하네요.
그럼 안 만들면 통장이 안 되냐고 물으니 그건 또 아니랍니다.
결국 카드 안 만들고 나왔는데 나올 때까지 표정이 안 좋더라고요.
필요 없는 분들은 끝까지 거절하세요.') unless Rails.env.production?

Report.create!(:id=>17,:user_id=>120,:report_category_id=>2,:title=>'이유도 안 알려주는 대출 거절',:default_view_count=>118,:created_at=>'2025-11-20 17:41:12',:updated_at=>'2025-11-20 17:41:12',
content: '십 년 가까이 연체 한 번 없이 거래했습니다.
전세 만기가 다가와서 대출을 신청했더니 문자 한 통으로 거절이네요.
이유를 물어보려고 전화해도 심사 결과라 알려줄 수 없다고 합니다.
다른 은행에 갔더니 부족한 부분을 하나하나 설명해 주고 방법도 알려줬습니다.
진작 옮길 걸 그랬습니다.') unless Rails.env.production?

Report.create!(:id=>18,:user_id=>41,:report_category_id=>5,:title=>'예가람저축은행??',:default_view_count=>139,:created_at=>'2026-03-02 18:51:23',:updated_at=>'2026-03-02 18:51:23',
               content: '별 그지 같은곳 다 보겠네
대출 될 것 처럼 이것저것 다 요구하고 존니 귀찬게 하더니
입금내역도 보내줬더니 봐도 잘 모르겠다고??, 좀 쳐 봐!!!
더하기 빼기도 못하냐??  그냥 더해도 수입 100만원 훨씬 넘는데 ㅂㅅ 같은 놈들
니네도 안봐도 비디오다.  어서 망해라
')

Propose.create!(:id=>1,:user_id=>1,:title=>'ㅎㅎㅎ 뭐 제안안해도 알아서 망할듯 ㅋㅋㅋㅋㅋ',
                content:'이놈들 동시다발적으로 사고 친거 걸렸네요
요즘은 언론사에 먹일 돈이 딸리나? 예전부터 쭉 있던일인데 이제야 터지네요~~',:created_at=>'2014-08-04 18:51:23',:updated_at=>'2014-08-04 18:51:23')
Propose.create!(:id=>2,:user_id=>1,:title=>'당연한 이야기이지만 있는 계좌와 카드를 해지 하세요',
                content: '카드는 해지시켰었는데
계좌해지를 안하고 있었네요
주변에는 계속 KB의 악독함을 알리고 카드와 계좌해지를 역설하고 있었는데 막상 저는 폐기를 못하고 있었네요
당장 카드와 계좌를 폐기하고 주변에도 그리하게 권고해주세요
',:created_at=>'2017-01-04 15:21:54',:updated_at=>'2017-01-04 15:21:54')


Bank.create!(:id=>1,:title=>'우리은행')
Bank.create!(:id=>2,:title=>'경남은행')
Bank.create!(:id=>3,:title=>'광주은행')
Bank.create!(:id=>4,:title=>'기업은행')
Bank.create!(:id=>5,:title=>'농협')
Bank.create!(:id=>6,:title=>'대구은행')
Bank.create!(:id=>7,:title=>'도이치은행')
Bank.create!(:id=>8,:title=>'부산은행')
Bank.create!(:id=>9,:title=>'비엔피파리바은행')
Bank.create!(:id=>10,:title=>'산림조합')
Bank.create!(:id=>11,:title=>'산업은행')
Bank.create!(:id=>12,:title=>'상호저축은행')
Bank.create!(:id=>13,:title=>'새마을금고')
Bank.create!(:id=>14,:title=>'수출입은행')
Bank.create!(:id=>15,:title=>'수협중앙회')
Bank.create!(:id=>16,:title=>'신용협동조합')
Bank.create!(:id=>17,:title=>'신한은행')
Bank.create!(:id=>18,:title=>'외환은행')
Bank.create!(:id=>19,:title=>'우체국')
Bank.create!(:id=>20,:title=>'전북은행')
Bank.create!(:id=>21,:title=>'제주은행')
Bank.create!(:id=>22,:title=>'하나은행')
Bank.create!(:id=>23,:title=>'BOA(뱅크오브아메리카)')
Bank.create!(:id=>24,:title=>'HSBC')
Bank.create!(:id=>25,:title=>'JP모간 체이스')
Bank.create!(:id=>26,:title=>'SC은행')
Bank.create!(:id=>27,:title=>'우리투자증권')
Bank.create!(:id=>28,:title=>'교보증권')
Bank.create!(:id=>29,:title=>'대신증권')
Bank.create!(:id=>30,:title=>'대우증권')
Bank.create!(:id=>31,:title=>'동부증권')
Bank.create!(:id=>32,:title=>'동양증권')
Bank.create!(:id=>33,:title=>'메리츠증권')
Bank.create!(:id=>34,:title=>'미래에셋증권')
Bank.create!(:id=>35,:title=>'부국증권')
Bank.create!(:id=>36,:title=>'삼성증권')
Bank.create!(:id=>37,:title=>'신영증권')
Bank.create!(:id=>38,:title=>'신한금융투자')
Bank.create!(:id=>39,:title=>'아이엠투자증권')
Bank.create!(:id=>40,:title=>'유진투자증권')
Bank.create!(:id=>41,:title=>'이트레이드증권')
Bank.create!(:id=>42,:title=>'키움증권')
Bank.create!(:id=>43,:title=>'하나대투증권')
Bank.create!(:id=>44,:title=>'하이투자증권')
Bank.create!(:id=>45,:title=>'한국투자증권')
Bank.create!(:id=>46,:title=>'한화투자증권')
Bank.create!(:id=>47,:title=>'현대증권')
Bank.create!(:id=>48,:title=>'HMC투자증권')
Bank.create!(:id=>49,:title=>'LIG투자증권')
Bank.create!(:id=>50,:title=>'NH농협증권')
Bank.create!(:id=>51,:title=>'SK증권')


ComplimentCategory.create!(:id=>1,:title=>'친절')
ComplimentCategory.create!(:id=>2,:title=>'대출승인')
ComplimentCategory.create!(:id=>3,:title=>'좋은상품 ')
ComplimentCategory.create!(:id=>4,:title=>'정직,성실')
ComplimentCategory.create!(:id=>5,:title=>'고객감동')
ComplimentCategory.create!(:id=>6,:title=>'기타')


Compliment.create!(:id=>1,:user_id=>1,:bank_id=>1,:compliment_category_id=>1,:title=>'우리은행 좋네요',:default_view_count=>137,:created_at=>'2023-08-02 18:49:49',:updated_at=>'2023-08-02 18:49:49',
content: '역시 망할 살인자-은행에 대적할 은행은 우리은행이지요~
홈페이지 진짜 잘만들었네
ㅂㅅ같은 살인자 은행놈들은 언제 플래시 버릴려나?')

Compliment.create!(:id=>2,:user_id=>1,:bank_id=>17,:compliment_category_id=>1,:title=>'신한은행도 좋음',:default_view_count=>131,:created_at=>'2022-09-11 14:33:10',:updated_at=>'2022-09-11 14:33:10',
content: '신한은행에 계좌 만들러 갔을때의 친절함은 감동으로 다가왔습니다.
KB,NH같은 썩은 공기업,공무원 마인드와는 차원이 다름이 몸소 느껴졌습니다.
신한은행 인터넷뱅킹 서비스도 역시 썩은은행들과는 차원이 다르네요
신한은행은 OTP만 만들면 리눅스도 인터넷 뱅킹이 잘 지원됩니다.')


Compliment.create!(:id=>3,:user_id=>1,:bank_id=>26,:compliment_category_id=>1,:title=>'SC은행 어떻게 된건가?',:default_view_count=>137,:created_at=>'2025-08-02 18:49:49',:updated_at=>'2025-08-02 18:49:49',
content: 'SC은행 친절하고 좋았는데, 요즘은 지점이 별로 안 보이네요
어떻게 망해야될 KB는 바글바글 늘어나고
좋은 은행들은 없어지는 모르겠네??
우간다보다 못한 금융 만드는데 KB가 일등 공신이지요
')

Compliment.create!(:id=>4,:user_id=>1,:bank_id=>26,:compliment_category_id=>1,:title=>'OK저축은행',:default_view_count=>137,:created_at=>'2026-03-02 18:49:49',:updated_at=>'2026-03-02 18:49:49',
                   content: '저축은행은 대표 OK저축은행, 지금은 완전한 제도권으로 서민들의 힘이 되어주는 저축은행입니다.
치열했던 전국시대를 통일한것 같은 이미지이지요
통일한 그 능력있는 시스템이 검증된것이라고 할 수 있겠습니다.
')


FaqCategory.create!(:id=>1,:title=>'불친절')
FaqCategory.create!(:id=>2,:title=>'비리,횡령')
FaqCategory.create!(:id=>3,:title=>'강매')

Faq.create!(:id=>1,:faq_category_id=>1,:title=>'이 은행은 왜 이렇게 불친절 한거지요?',
:content=>'KB는 친절따위는 이미 쓰레기통에 버린지 오래인 은행이다.
어짜피 망해도 다시 정부에서 지원해줄 꺼니깐 우리는 걱정이 없어! ㅎㅎ 부럽냐?')
Faq.create!(:id=>2,:faq_category_id=>1,:title=>'서민들에게 대출 해주긴 하나요?',
:content=>'귀찮은 거지들 대출해주기는 정말 짜증나
그래서 우리는 사채업자들에게 대출을 잘해준다고
거지들은 어짜피 사채쓰면 되잖어?')
Faq.create!(:id=>3,:faq_category_id=>1,:title=>'대체 고객을 뭘로 보는거지요?',:content=>'귀찮은 거지새끼들로 보는데?')
Faq.create!(:id=>4,:faq_category_id=>1,:title=>'저런 직원들은 어디서 구했나요?',:content=>'당연히 아무것도 모르는 대학교 졸업한 애송이들로 채워넣지
광고비에 돈을 펑펑 쓰고 있기떄문에 직접 당해보지 않으면 여기가 좋은곳인줄 알거든')
Faq.create!(:id=>5,:faq_category_id=>1,:title=>'짜증이 얼굴에 쓰여있는 이유는 뭐지요?',:content=>'일 끝나고 놀아야되는데 거지들이 귀찮게 하면 얼마나 짜증나는데!!!')
Faq.create!(:id=>6,:faq_category_id=>2,:title=>'왜 이 살인자-은행은 비리의 온상인거지요?',:content=>'우리는 각 임직원이 은행돈도 내돈, 세금도 우리돈이라는 생각으로 근무하며
돈을 물쓰듯 합니다. 몇억쯤 띠어 먹는거는 우리의 특권입니다.')
Faq.create!(:id=>7,:faq_category_id=>2,:title=>'대체 언제까지 그런식으로 비리와 횡령을 해나갈껀가요?',:content=>'아 어짜피 거지들이 모은돈좀 쓰겠다는 시비거냐??, 아님 나라에서 세금으로 해줄꺼고
우리의 띠어먹는 이 실력으로 세계로 진출해서 한국의 이름을 세계에 알릴꺼다.')
Faq.create!(:id=>8,:faq_category_id=>3,:title=>'왜 강매를 시키나요?',:content=>'우리는 망해도 세금으로 먹여살려주는 대형 은행이다.
꼬우면 다른은행가~')


AdModel.create!(id: 1, :user_id=>1, :title=>'미친개', :description=>'역시 살인자-은행하면 미친개가 떠오르지 않나요??
살인자-은행의 상징이되면 좋을 미친개 입니다', :photo=>File.open(Rails.root.join("public", "images", "lovely_dog.jpg")),
                content: '으르릉 컹컹~~
내가 아무리 미친개라도 저런 개같은 은행의 모델은 억만금을 줘도 안해!!!
돈에 미치면 개만도 못한다더니 이승기,김연아는 바로 모델하더구만
에이 퉤퉤~~!!!')

AdModel.create!(id: 2, :user_id=>1, :title=>'前 대통령님', :description=>'사대강 살리기로 대한민국의 역사를 다시 쓴 샐러리맨의 신화인 前 대통령님
하여간 왠지 KB와 너무나 잘 어울리는 얼굴과 행동들이 KB의 CEO같은 이명박 前 대통령님', :photo=>File.open(Rails.root.join("public", "images", "mrpre.jpg")),
                content: '네 제가 모델이라고요? 제가 모델 해봐서 아는데 이거 영광입니다.
  KB모델 하면 뭐 떨어지는거 있나요? 저의 <code>혐오스럽지</code> 않은 얼굴로 KB를 알리는데 노력하겠습니다.')

AdModel.create!(id: 3, :user_id=>1, :title=>'순실이', :description=>'국민은행하면 횡령,횡포 횡령,횡포하면 바로 순시리지요?
우리가 찾던 완벽히 어울리는 모델입니다!!!', :photo=>File.open(Rails.root.join("public", "images", "sunsiry.jpg")),
                content:  '내가 이런거나 하게 생겼어!!
나 이대 짤린 딸 가진 엄마야~
하긴 국민은행의 횡령 횡포는 나와 우열을 가릴 수 없긴 하지')

AdModel.create!(id: 4, :user_id=>1, :title=>'석열이', :description=>'국민은행하면 바보, 미친짓이지요?
그야말로 국민은행의 모델', :photo=>File.open(Rails.root.join("public", "images", "ysy.jpg")),
                content:  '띠리리리링~~ 몰라, 나 술 퍼먹을꺼야
그러다가 기분 나쁘면 계엄이야 계엄~~!!')



Notice.create!(id: 1,user_id: 1,title: 'www.anti-kb.net이 새롭게 태어났습니다.',:created_at=>'2014-08-04 18:51:23',:updated_at=>'2014-08-04 18:51:23',
content: '그 동안 관리되지 못했던 anti-kb가 새롭게 리뉴얼 되어서 오픈하였습니다.
기존과 크게 다른점은 없지만 몇몇 메뉴를 보강하고 서버와 언어를 바꿨습니다.
변함없이 살인자-은행이 망할때까지 운영해나가겠습니다.')
Notice.create!(id: 2,user_id: 1,title: 'www.antikb.site 도메인 추가 및 재오픈',:created_at=>'2017-01-04 18:51:23',:updated_at=>'2017-01-04 18:51:23',
content: '개인적인 운영비용 충당의 어려움으로 인해 또다시 얼마동안 서비스되지 못하고 폐쇄되었던점 사과드립니다.
기존 데이터는 그대로 보존하고서 업데이트후에 오픈하였습니다.
몇몇 날짜 데이터와 방문자 데이터가 상실되었지만 복구중입니다.
도메인도 추가되어 이제 www.antikb.site로도 접속됩니다.
이제 살인자-은행 망하는 그날까지 중단없이 서비스 하겠습니다.')
Notice.create!(id: 3,user_id: 1,title: 'www.anti-kb.site 도메인 추가 및 재오픈.',:created_at=>'2020-10-14 18:51:23',:updated_at=>'2020-10-14 18:51:23',
content: '도메인과 서버 관련으로 또 몇일 운영을 못했던 anti-kb가 또 다시 새롭게 리뉴얼 오픈하였습니다.
기본 서버보다 훨씬 좋은 사양과 최신버전으로 빠르게 작동하는 사이트를 완성하였습니다~~!!
살인자-은행이 망할는 그날까지! anti-kb.site는 활동할 것입니다.')
Notice.create!(id: 4,user_id: 1,title: 'www.anti-kb.info 도메인 추가 및 재오픈.',:created_at=>'2026-01-10 20:33:45',:updated_at=>'2026-01-10 20:33:45',
               content: '도메인업체가 1년만 세일하고 바가지 씌우는게 정책이네, 안정화 될 때 까지 도메인이 좀 바뀌게 되어 불편을 초래하여 죄송합니다.
살인자-은행이 망할는 그날까지! anti-kb.info는 활동할 것입니다.')
