import html
G={ # header, row1, row2
 'blue':('#5B8DEF','#EEF3FE','#E3EBFD'),'purple':('#9B6FE0','#F4EFFD','#EBE2FB'),'green':('#4CAF6E','#EBF6EF','#DFF0E5'),
 'orange':('#F0964A','#FEF3E8','#FCE8D5'),'red':('#E8645A','#FDEDEB','#FAE0DD'),'teal':('#2FA89A','#E6F5F3','#D6EFEB')}
B={'PK':'#F5A623','FK':'#2F6FE0','UQ':'#8B5CF6'}
T=[
('USER','المستخدمون (حاج / دفّاع / موظف)','blue',[('PK','user_id','INT'),('','full_name','VARCHAR'),('UQ','email','VARCHAR'),('','password','VARCHAR (hash)'),('','phone','VARCHAR'),('','country_code','VARCHAR'),('','user_type','VARCHAR'),('','nationality','VARCHAR'),('','gender','VARCHAR'),('','has_condition','TINYINT'),('','condition_type','VARCHAR'),('','condition_note','VARCHAR'),('','blood_type','VARCHAR'),('','photo_url','VARCHAR'),('','created_at','TIMESTAMP')]),
('PASSWORD_RESETS','نسيت كلمة المرور','blue',[('PK','reset_id','INT'),('FK','user_id','→ USER'),('','token','VARCHAR'),('','expires_at','DATETIME'),('','used','TINYINT')]),
('API_TOKEN','جلسات التطبيق','blue',[('PK','token_id','INT'),('FK','user_id','→ USER'),('UQ','token_hash','CHAR(64)'),('','created_at','TIMESTAMP'),('','last_used_at','DATETIME'),('','expires_at','DATETIME')]),
('LOGIN_ATTEMPT','حماية تسجيل الدخول','blue',[('PK','k','CHAR(40)'),('','attempts','INT'),('','last_at','DATETIME')]),
('DRIVER','الدفّاع / المتطوع','purple',[('PK FK','driver_id','→ USER'),('','national_id','VARCHAR'),('','organization_name','VARCHAR'),('','status','VARCHAR'),('','is_online','TINYINT'),('FK','current_zone_id','→ ZONE'),('FK','approved_by','→ STAFF'),('','approved_at','DATETIME')]),
('STAFF','فريق العمل (الشركة)','purple',[('PK FK','staff_id','→ USER'),('','staff_role','VARCHAR'),('','status','VARCHAR'),('FK','zone_id','→ ZONE'),('','job_title','VARCHAR'),('FK','created_by','→ STAFF'),('','created_at','TIMESTAMP')]),
('COLLECTIONPOINT','نقاط التجميع','green',[('PK','collection_point_id','INT'),('','name','VARCHAR'),('','area','VARCHAR'),('','lat','DOUBLE'),('','lng','DOUBLE')]),
('ZONE','المناطق (أبواب الحرم والمشاعر)','green',[('PK','zone_id','INT'),('','zone_name','VARCHAR'),('','zone_type','VARCHAR'),('FK','collection_point_id','→ COLLECTIONPOINT'),('','lat','DOUBLE'),('','lng','DOUBLE'),('','capacity','INT'),('','status','VARCHAR'),('','condition_status','VARCHAR'),('UQ','qr_code','VARCHAR'),('','notes','VARCHAR'),('','created_at','TIMESTAMP')]),
('CART','العربات (ملك خطوة حاج)','green',[('PK','cart_id','INT'),('FK','zone_id','→ ZONE'),('FK','collection_point_id','→ COLLECTIONPOINT'),('','status','VARCHAR'),('','light_status','VARCHAR'),('FK','donated_by','→ USER'),('','maintenance_note','VARCHAR'),('','maintenance_since','DATETIME'),('','created_at','TIMESTAMP')]),
('BOOKING','الحجوزات','orange',[('PK','booking_id','INT'),('FK','cart_id','→ CART'),('FK','renter_id','→ USER'),('FK','driver_id','→ DRIVER'),('FK','zone_id','→ ZONE'),('','status','VARCHAR'),('','driver_status','VARCHAR'),('','qr_token','VARCHAR'),('','created_at','TIMESTAMP'),('','pickup_deadline','DATETIME'),('','picked_up_at','DATETIME'),('','due_at','DATETIME'),('','overdue_at','DATETIME'),('','ended_at','DATETIME'),('','fault_flag','TINYINT')]),
('DRIVER_REQUEST','طلبات الدفّاع (بث لأقرب المتاحين)','orange',[('PK','request_id','INT'),('FK','booking_id','→ BOOKING'),('FK','driver_id','→ DRIVER'),('','status','VARCHAR'),('','offered_at','TIMESTAMP'),('','responded_at','DATETIME')]),
('CART_RETURN','إرجاع العربة وحالتها','red',[('PK','return_id','INT'),('UQ FK','booking_id','→ BOOKING'),('FK','cart_id','→ CART'),('FK','zone_id','→ ZONE'),('FK','returned_by','→ USER'),('','method','VARCHAR'),('','cart_condition','VARCHAR'),('','issue_note','VARCHAR'),('','returned_at','TIMESTAMP')]),
('RATING','التقييمات (الخدمة / الدفّاع)','red',[('PK','rating_id','INT'),('FK','user_id','→ USER'),('','target_type','VARCHAR'),('','target_id','INT'),('FK','booking_id','→ BOOKING'),('','stars','TINYINT'),('','comment','VARCHAR'),('','created_at','TIMESTAMP')]),
('NOTIFICATION','الإشعارات','teal',[('PK','notification_id','INT'),('FK','user_id','→ USER'),('','type','VARCHAR'),('','title','VARCHAR'),('','body','VARCHAR'),('FK','booking_id','→ BOOKING'),('','is_read','TINYINT'),('','created_at','TIMESTAMP')]),
('SUPPORT_MESSAGE','رسائل الدعم','teal',[('PK','support_id','INT'),('FK','user_id','→ USER'),('','name','VARCHAR'),('','email','VARCHAR'),('','subject','VARCHAR'),('','message','TEXT'),('','status','VARCHAR'),('','reply','TEXT'),('FK','replied_by','→ STAFF'),('','replied_at','DATETIME'),('','created_at','TIMESTAMP')]),
]
E=[('USER','DRIVER','1:1'),('USER','STAFF','1:1'),('USER','BOOKING','1:N'),('USER','NOTIFICATION','1:N'),('USER','SUPPORT_MESSAGE','1:N'),
   ('USER','PASSWORD_RESETS','1:N'),('USER','API_TOKEN','1:N'),('USER','RATING','1:N'),('DRIVER','BOOKING','1:N'),('DRIVER','DRIVER_REQUEST','1:N'),
   ('COLLECTIONPOINT','ZONE','1:N'),('ZONE','CART','1:N'),('ZONE','BOOKING','1:N'),('ZONE','STAFF','1:N'),('ZONE','DRIVER','1:N'),('ZONE','CART_RETURN','1:N'),
   ('CART','BOOKING','1:N'),('BOOKING','CART_RETURN','1:0..1'),('BOOKING','DRIVER_REQUEST','1:N'),('BOOKING','RATING','1:N'),('BOOKING','NOTIFICATION','1:N'),
   ('STAFF','SUPPORT_MESSAGE','1:N')]
def badges(k):
    if not k: return '<TD WIDTH="56" ALIGN="LEFT"> </TD>'
    cells=''.join(f'<TD BGCOLOR="{B[x]}" STYLE="rounded" WIDTH="24" HEIGHT="15" FIXEDSIZE="TRUE"><FONT COLOR="white" POINT-SIZE="8"><B>{x}</B></FONT></TD>' for x in k.split())
    return f'<TD WIDTH="56" ALIGN="LEFT"><TABLE BORDER="0" CELLSPACING="2" CELLPADDING="0"><TR>{cells}<TD></TD></TR></TABLE></TD>'
def node(n,ar,g,cols):
    h,r1,r2=G[g]
    rows=''
    for i,(k,c,t) in enumerate(cols):
        bg=r1 if i%2==0 else r2
        name=f'<B>{c}</B>' if 'PK' in k else c
        tcol='#2F6FE0' if t.startswith('→') else '#8A8F98'
        rows+=(f'<TR><TD BGCOLOR="{bg}" ALIGN="LEFT"><TABLE BORDER="0" CELLSPACING="0" CELLPADDING="2"><TR>{badges(k)}'
               f'<TD ALIGN="LEFT" WIDTH="150"><FONT POINT-SIZE="11" COLOR="#1F2937">{name}</FONT></TD>'
               f'<TD ALIGN="RIGHT" WIDTH="120"><FONT POINT-SIZE="9" COLOR="{tcol}">{html.escape(t)}</FONT></TD></TR></TABLE></TD></TR>')
    return (f'{n} [label=<<TABLE BORDER="2" COLOR="{h}" CELLBORDER="0" CELLSPACING="0" CELLPADDING="3" STYLE="rounded" BGCOLOR="white">'
            f'<TR><TD BGCOLOR="{h}" CELLPADDING="7"><FONT POINT-SIZE="14" COLOR="white"><B>{ar}</B></FONT><BR/><FONT POINT-SIZE="10" COLOR="#FFFFFFDD">({n})</FONT></TD></TR>'
            f'{rows}</TABLE>>];')
dot=['digraph ERD {','graph [rankdir=LR, bgcolor="white", pad=0.3, nodesep=0.35, ranksep=0.9, splines=ortho, fontname="IBM Plex Sans Arabic", newrank=true];',
     'node [shape=plain, fontname="IBM Plex Sans Arabic"];','edge [color="#3B3F46", penwidth=1.6, arrowhead=none, fontname="IBM Plex Sans Arabic", fontsize=11];']
dot+= [node(*t) for t in T]
for a,b,l in E:
    dot.append(f'{a} -> {b} [constraint=false, xlabel=<<TABLE BORDER="1" COLOR="#3B3F46" CELLBORDER="0" CELLPADDING="2" STYLE="rounded" BGCOLOR="white"><TR><TD><FONT POINT-SIZE="10"><B> {l} </B></FONT></TD></TR></TABLE>>];')
# columns (ranks) to mimic the old layout
cols=[['USER','LOGIN_ATTEMPT'],['PASSWORD_RESETS','API_TOKEN','NOTIFICATION'],['DRIVER','STAFF','SUPPORT_MESSAGE'],
      ['COLLECTIONPOINT','ZONE','CART'],['BOOKING','DRIVER_REQUEST'],['CART_RETURN','RATING']]
for c in cols:
    dot.append('{rank=same; '+'; '.join(c)+';}')
    for x,y in zip(c,c[1:]): dot.append(f'{x} -> {y} [style=invis, constraint=false];')
for a,b in zip(cols,cols[1:]): dot.append(f'{a[0]} -> {b[0]} [style=invis, weight=20];')
dot.append('}')
open('erd.dot','w',encoding='utf8').write('\n'.join(dot))
