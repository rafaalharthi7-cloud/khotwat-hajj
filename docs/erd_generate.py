import html
G={ # header, row1, row2 — ألوان تطبيق خطوة حاج
 'blue':('#292A27','#FFFFFF','#F6F1E9'),    # فحمي: الحسابات
 'purple':('#655D54','#FFFFFF','#F4EEE6'),  # بني رمادي: الأشخاص
 'green':('#3F4935','#FFFFFF','#F0F2EA'),   # زيتي: المناطق والعربات
 'orange':('#A87552','#FFFFFF','#F8EFE7'),  # نحاسي: الحجز
 'red':('#8C6A4F','#FFFFFF','#F5EDE5'),     # نحاسي غامق: الإرجاع والتقييم
 'teal':('#7D7466','#FFFFFF','#F3EFE9'),    # حجري غامق: الإشعارات والدعم
 'hajj':('#4A3B2F','#FFFFFF','#F2EBE2'),
 'ai':('#B8893C','#FFFFFF','#FBF4E6')}      # ذهبي: الذكاء الاصطناعي    # بني داكن: موسم الحج (الحملات)
B={'PK':'#A87552','FK':'#3F4935','UQ':'#655D54'}
T=[
('USER','المستخدمون (حاج / دفّاع / موظف / حملة)','blue',[('PK','user_id','INT'),('','full_name','VARCHAR'),('UQ','email','VARCHAR'),('','password','VARCHAR (hash)'),('','phone','VARCHAR'),('','country_code','VARCHAR'),('','user_type','VARCHAR'),('','nationality','VARCHAR'),('','gender','VARCHAR'),('','has_condition','TINYINT'),('','condition_type','VARCHAR'),('','condition_note','VARCHAR'),('','blood_type','VARCHAR'),('','access_needs','VARCHAR'),('','first_aid','TINYINT'),('','photo_url','VARCHAR'),('','verify_type','VARCHAR'),('','verify_doc','VARCHAR'),('','verify_status','VARCHAR'),('','verify_note','VARCHAR'),('','birth_year','SMALLINT'),('FK','verified_by','→ STAFF'),('','verified_at','DATETIME'),('','created_at','TIMESTAMP')]),
('API_TOKEN','جلسات التطبيق','blue',[('PK','token_id','INT'),('FK','user_id','→ USER'),('UQ','token_hash','CHAR(64)'),('','created_at','TIMESTAMP'),('','last_used_at','DATETIME'),('','expires_at','DATETIME')]),
('EMERGENCY_CONTACT','جهات اتصال الطوارئ','blue',[('PK','contact_id','INT'),('FK','user_id','→ USER'),('','contact_name','VARCHAR'),('','relation','VARCHAR'),('','country_code','VARCHAR'),('','contact_phone','VARCHAR'),('','created_at','TIMESTAMP')]),
('LOGIN_ATTEMPT','حماية تسجيل الدخول','blue',[('PK','k','CHAR(40)'),('','attempts','INT'),('','last_at','DATETIME')]),
('DRIVER','الدفّاع / المتطوع','purple',[('PK FK','driver_id','→ USER'),('','national_id','VARCHAR'),('','organization_name','VARCHAR'),('','sign_language','TINYINT'),('','status','VARCHAR'),('','is_online','TINYINT'),('FK','current_zone_id','→ ZONE'),('FK','approved_by','→ STAFF'),('','approved_at','DATETIME')]),
('STAFF','فريق العمل (الشركة)','purple',[('PK FK','staff_id','→ USER'),('','staff_role','VARCHAR'),('','status','VARCHAR'),('FK','zone_id','→ ZONE'),('','job_title','VARCHAR'),('FK','created_by','→ STAFF'),('','created_at','TIMESTAMP')]),
('ZONE','المناطق (أبواب الحرم والمشاعر)','green',[('PK','zone_id','INT'),('','zone_name','VARCHAR'),('','zone_type','VARCHAR'),('','lat','DOUBLE'),('','lng','DOUBLE'),('','capacity','INT'),('','status','VARCHAR'),('','condition_status','VARCHAR'),('UQ','qr_code','VARCHAR'),('','notes','VARCHAR'),('','created_at','TIMESTAMP')]),
('CART','العربات (ملك خطوة حاج)','green',[('PK','cart_id','INT'),('FK','zone_id','→ ZONE'),('','status','VARCHAR'),('','light_status','VARCHAR'),('FK','donated_by','→ USER'),('','maintenance_note','VARCHAR'),('','maintenance_since','DATETIME'),('','created_at','TIMESTAMP')]),
('BOOKING','الحجوزات','orange',[('PK','booking_id','INT'),('FK','cart_id','→ CART'),('FK','renter_id','→ USER'),('FK','driver_id','→ DRIVER'),('FK','zone_id','→ ZONE'),('','status','VARCHAR'),('','driver_status','VARCHAR'),('','qr_token','VARCHAR'),('','created_at','TIMESTAMP'),('','pickup_deadline','DATETIME'),('','picked_up_at','DATETIME'),('','due_at','DATETIME'),('','overdue_at','DATETIME'),('','ended_at','DATETIME'),('','fault_flag','TINYINT'),('','dropoff_type','VARCHAR'),('FK','dropoff_zone_id','→ ZONE'),('','dropoff_place','VARCHAR')]),
('CART_COLLECTION','استلام العربة من مكان الحاج','orange',[('PK','collection_id','INT'),('FK','cart_id','→ CART'),('FK','from_zone_id','→ ZONE'),('FK','booking_id','→ BOOKING'),('FK','driver_id','→ DRIVER'),('','lat','DOUBLE'),('','lng','DOUBLE'),('','place_note','VARCHAR'),('','status','VARCHAR'),('','cart_condition','VARCHAR'),('FK','to_zone_id','→ ZONE'),('','created_at','TIMESTAMP'),('','assigned_at','DATETIME'),('','done_at','DATETIME')]),
('DRIVER_REQUEST','طلبات الدفّاع (بث لأقرب المتاحين)','orange',[('PK','request_id','INT'),('FK','booking_id','→ BOOKING'),('FK','driver_id','→ DRIVER'),('','status','VARCHAR'),('','offered_at','TIMESTAMP'),('','responded_at','DATETIME')]),
('CART_RETURN','إرجاع العربة وحالتها','red',[('PK','return_id','INT'),('UQ FK','booking_id','→ BOOKING'),('FK','cart_id','→ CART'),('FK','zone_id','→ ZONE'),('FK','returned_by','→ USER'),('','method','VARCHAR'),('','cart_condition','VARCHAR'),('','issue_note','VARCHAR'),('','returned_at','TIMESTAMP')]),
('RATING','التقييمات (الخدمة / الدفّاع)','red',[('PK','rating_id','INT'),('FK','user_id','→ USER'),('','target_type','VARCHAR'),('','target_id','INT'),('FK','booking_id','→ BOOKING'),('','stars','TINYINT'),('','comment','VARCHAR'),('','created_at','TIMESTAMP')]),
('NOTIFICATION','الإشعارات','teal',[('PK','notification_id','INT'),('FK','user_id','→ USER'),('','type','VARCHAR'),('','title','VARCHAR'),('','body','VARCHAR'),('FK','booking_id','→ BOOKING'),('','is_read','TINYINT'),('','created_at','TIMESTAMP')]),
('SUPPORT_MESSAGE','رسائل الدعم','teal',[('PK','support_id','INT'),('FK','user_id','→ USER'),('','name','VARCHAR'),('','email','VARCHAR'),('','subject','VARCHAR'),('','message','TEXT'),('','status','VARCHAR'),('','reply','TEXT'),('FK','replied_by','→ STAFF'),('','replied_at','DATETIME'),('','created_at','TIMESTAMP')]),
('CAMPAIGN','حملات الحج','hajj',[('PK FK','campaign_id','→ USER'),('','campaign_name','VARCHAR'),('UQ','license_no','VARCHAR'),('','pilgrims_count','INT'),('','status','VARCHAR'),('FK','approved_by','→ STAFF'),('','approved_at','DATETIME')]),
('HAJJ_VOLUNTEER','متطوعو الحج (بتصريح)','hajj',[('PK FK','volunteer_id','→ USER'),('FK','campaign_id','→ CAMPAIGN'),('','permit_no','VARCHAR'),('','permit_type','VARCHAR'),('','from_outside','TINYINT'),('','added_by_campaign','TINYINT'),('','status','VARCHAR'),('','created_at','TIMESTAMP')]),
('HAJJ_REQUEST','طلبات عربات الحملات','hajj',[('PK','request_id','INT'),('FK','campaign_id','→ CAMPAIGN'),('FK','zone_id','→ ZONE'),('','carts_count','INT'),('','pickup_date','DATE'),('','return_date','DATE'),('','status','VARCHAR'),('','note','VARCHAR'),('FK','decided_by','→ STAFF')]),
('HAJJ_CART','عهدة الحملة: العربة مع أي حاج','hajj',[('PK','hc_id','INT'),('FK','request_id','→ HAJJ_REQUEST'),('FK','campaign_id','→ CAMPAIGN'),('FK','cart_id','→ CART'),('','pilgrim_name','VARCHAR'),('','pilgrim_phone','VARCHAR'),('','camp_no','VARCHAR'),('','pilgrim_nationality','VARCHAR'),('','pilgrim_gender','VARCHAR'),('','pilgrim_age','TINYINT'),('','pilgrim_condition','VARCHAR'),('','pilgrim_access','VARCHAR'),('','pilgrim_note','VARCHAR'),('FK','volunteer_id','→ HAJJ_VOLUNTEER'),('','status','VARCHAR'),('','last_check_date','DATE'),('','last_check_status','VARCHAR')]),
('TRIP_ASSIGNMENT','إسناد الرحلة: المتطوع + العربة + الحاج','orange',[('PK','assignment_id','INT'),('UQ FK','booking_id','→ BOOKING'),('FK','driver_id','→ DRIVER'),('FK','pilgrim_id','→ USER'),('FK','cart_id','→ CART'),('','stage','VARCHAR'),('','accepted_at','DATETIME'),('','cart_assigned_at','DATETIME'),('','met_at','DATETIME'),('','ended_at','DATETIME'),('FK','ended_by','→ USER'),('','end_lat','DOUBLE'),('','end_lng','DOUBLE'),('','closed_at','DATETIME'),('FK','return_zone_id','→ ZONE')]),
('DEMAND_FORECAST','توقع الطلب (ذكاء اصطناعي)','ai',[('PK','forecast_id','INT'),('FK','zone_id','→ ZONE'),('','forecast_hour','DATETIME'),('','expected_bookings','DECIMAL'),('','expected_volunteers','DECIMAL'),('','prayer','VARCHAR'),('','model_version','VARCHAR'),('','created_at','TIMESTAMP')]),
('ASSISTANT_LOG','سجل المساعد الصوتي (ذكاء اصطناعي)','ai',[('PK','log_id','INT'),('FK','user_id','→ USER'),('','utterance','VARCHAR'),('','intent','VARCHAR'),('FK','zone_id','→ ZONE'),('','created_at','TIMESTAMP')]),
('HAJJ_CHECK','التفقّد اليومي (إجباري)','hajj',[('PK','check_id','INT'),('FK','hc_id','→ HAJJ_CART'),('','check_date','DATE'),('','status','VARCHAR'),('','note','VARCHAR'),('FK','checked_by','→ USER')]),
]
E=[('USER','EMERGENCY_CONTACT','1:N'),('USER','DRIVER','1:1'),('USER','STAFF','1:1'),('USER','BOOKING','1:N'),('USER','NOTIFICATION','1:N'),('USER','SUPPORT_MESSAGE','1:N'),
   ('USER','API_TOKEN','1:N'),('USER','RATING','1:N'),('DRIVER','BOOKING','1:N'),('DRIVER','DRIVER_REQUEST','1:N'),
   ('ZONE','CART','1:N'),('ZONE','CART_COLLECTION','1:N'),('CART','CART_COLLECTION','1:N'),('DRIVER','CART_COLLECTION','1:N'),('BOOKING','CART_COLLECTION','1:0..1'),('ZONE','BOOKING','1:N'),('ZONE','STAFF','1:N'),('ZONE','DRIVER','1:N'),('ZONE','CART_RETURN','1:N'),
   ('CART','BOOKING','1:N'),('BOOKING','CART_RETURN','1:0..1'),('BOOKING','DRIVER_REQUEST','1:N'),('BOOKING','RATING','1:N'),('BOOKING','NOTIFICATION','1:N'),
   ('STAFF','SUPPORT_MESSAGE','1:N'),
   ('USER','CAMPAIGN','1:1'),('CAMPAIGN','HAJJ_VOLUNTEER','1:N'),('CAMPAIGN','HAJJ_REQUEST','1:N'),('HAJJ_REQUEST','HAJJ_CART','1:N'),
   ('CART','HAJJ_CART','1:N'),('HAJJ_VOLUNTEER','HAJJ_CART','1:N'),('HAJJ_CART','HAJJ_CHECK','1:N'),('ZONE','HAJJ_REQUEST','1:N'),
   ('ZONE','DEMAND_FORECAST','1:N'),('USER','ASSISTANT_LOG','1:N'),('ZONE','ASSISTANT_LOG','1:N'),('STAFF','USER','1:N'),
   ('BOOKING','TRIP_ASSIGNMENT','1:0..1'),('DRIVER','TRIP_ASSIGNMENT','1:N'),('CART','TRIP_ASSIGNMENT','1:N'),('USER','TRIP_ASSIGNMENT','1:N')]
def badges(k):
    if not k: return '<TD WIDTH="64" ALIGN="LEFT"> </TD>'
    cells=''.join(f'<TD BGCOLOR="{B[x]}" STYLE="rounded" WIDTH="28" HEIGHT="18" FIXEDSIZE="TRUE"><FONT COLOR="white" POINT-SIZE="10"><B>{x}</B></FONT></TD>' for x in k.split())
    return f'<TD WIDTH="64" ALIGN="LEFT"><TABLE BORDER="0" CELLSPACING="2" CELLPADDING="0"><TR>{cells}<TD></TD></TR></TABLE></TD>'
def node(n,ar,g,cols):
    h,r1,r2=G[g]
    rows=''
    for i,(k,c,t) in enumerate(cols):
        bg=r1 if i%2==0 else r2
        name=f'<B>{c}</B>' if 'PK' in k else c
        tcol='#3F4935' if t.startswith('→') else '#7A7065'
        rows+=(f'<TR><TD BGCOLOR="{bg}" ALIGN="LEFT"><TABLE BORDER="0" CELLSPACING="0" CELLPADDING="2"><TR>{badges(k)}'
               f'<TD ALIGN="LEFT" WIDTH="175"><FONT POINT-SIZE="14" COLOR="#292A27">{name}</FONT></TD>'
               f'<TD ALIGN="RIGHT" WIDTH="140"><FONT POINT-SIZE="11.5" COLOR="{tcol}">{html.escape(t)}</FONT></TD></TR></TABLE></TD></TR>')
    return (f'{n} [label=<<TABLE BORDER="2" COLOR="{h}" CELLBORDER="0" CELLSPACING="0" CELLPADDING="4" STYLE="rounded" BGCOLOR="white">'
            f'<TR><TD BGCOLOR="{h}" CELLPADDING="7"><FONT POINT-SIZE="18" COLOR="white"><B>{ar}</B></FONT><BR/><FONT POINT-SIZE="12" COLOR="#F3EDE3">({n})</FONT></TD></TR>'
            f'{rows}</TABLE>>];')
dot=['digraph ERD {','graph [rankdir=LR, bgcolor="#FAF7F1", pad=0.3, nodesep=0.35, ranksep=0.9, splines=ortho, fontname="IBM Plex Sans Arabic", newrank=true];',
     'node [shape=plain, fontname="IBM Plex Sans Arabic"];','edge [color="#655D54", penwidth=2, arrowhead=none, fontname="IBM Plex Sans Arabic", fontsize=11];']
dot+= [node(*t) for t in T]
for a,b,l in E:
    dot.append(f'{a} -> {b} [constraint=false, xlabel=<<TABLE BORDER="1" COLOR="#655D54" CELLBORDER="0" CELLPADDING="3" STYLE="rounded" BGCOLOR="#FFFFFF"><TR><TD><FONT POINT-SIZE="13" COLOR="#292A27"><B> {l} </B></FONT></TD></TR></TABLE>>];')
# columns (ranks) to mimic the old layout
cols=[['USER','LOGIN_ATTEMPT'],['EMERGENCY_CONTACT','API_TOKEN','NOTIFICATION'],['DRIVER','STAFF','SUPPORT_MESSAGE'],
      ['ZONE','CART'],['BOOKING','DRIVER_REQUEST','TRIP_ASSIGNMENT'],['CART_RETURN','RATING','CART_COLLECTION'],['CAMPAIGN','HAJJ_VOLUNTEER','HAJJ_REQUEST'],['HAJJ_CART','HAJJ_CHECK'],['DEMAND_FORECAST','ASSISTANT_LOG']]
for c in cols:
    dot.append('{rank=same; '+'; '.join(c)+';}')
    for x,y in zip(c,c[1:]): dot.append(f'{x} -> {y} [style=invis, constraint=false];')
for a,b in zip(cols,cols[1:]): dot.append(f'{a[0]} -> {b[0]} [style=invis, weight=20];')
dot.append('}')
open('erd.dot','w',encoding='utf8').write('\n'.join(dot))
