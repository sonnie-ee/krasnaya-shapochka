program krasnayashapochka;
uses GraphABC;
var ekr: array[0..9, 0..9] of integer;
pic: array[1..7] of picture;
wolfboard: array [0..9, 0..9] of integer;
i, j, ish, jsh, t, tw, k, sizex, sizey, x, y, wx, wy, nelk, nch, nkor, nax, nfl, nw, n, m, di, dj, c, pred, move : integer;
procedure board(x, y, i, j: integer);
begin
  setwindowsize (500, 540);
  x:=0;
  y:=0;
  for i:=0 to 9 do begin
    for j:=0 to 9 do
      begin
      rectangle (x, y, x+50, y+50);
    x:=x+50;
    end;
    y:=y+50;
    x:=0;
  end;
end;
procedure keydown(key:integer);
begin
  c:=key;
  end;
  
procedure wolf;
var ti, tj, over, i, j: integer;
begin
  ti:=0;
  tj:=0;
  over:=0;
  if wx=-1 then exit;
  wx:=-1; wy:=-1;
  for ti:=0 to 9 do
    for tj:=0 to 9 do
      if ekr[ti, tj]=7 then begin
        wx:=ti;
        wy:=tj;
    end;
    if (wx=-1) or ((wx=ish) and (wy=jsh))
      then over:=1;
    for ti:=0 to 9 do
      for tj:=0 to 9 do
      begin
        if ekr[ti, tj]=3 
          then wolfboard[ti, tj]:=-1
          else wolfboard[ti, tj]:=-2;
        end;    
        wolfboard[wx, wy]:=0;
        move:=0;
        
        repeat
        for ti:=0 to 9 do 
          for tj:=0 to 9 do begin
            if wolfboard[ti, tj]=move then
              begin
                if (ti+1<=9) and (wolfboard[ti+1, tj]=-2)
                  then wolfboard[ti+1, tj]:=move+1;
                if (ti-1>=0) and (wolfboard[ti-1, tj]=-2)
                  then wolfboard[ti-1, tj]:=move+1;
                if (tj+1<=9) and (wolfboard[ti, tj+1]=-2)
                  then wolfboard[ti, tj+1]:=move+1;
                if (tj-1>=0) and (wolfboard[ti, tj-1]=-2)
                  then wolfboard[ti, tj-1]:=move+1;
               end;
             end;
             if wolfboard[ish, jsh]>0
               then over:=1;
          move:=move+1;
          until (over=1) or (move>100);
          if over=1
          then begin
          ti:=ish;
          tj:=jsh;
          move:=wolfboard[ti, tj];
          while move>1 do
          begin
            if (ti+1<=9) and (wolfboard[ti+1, tj]=move-1) then
              ti:=ti+1
            else if (ti-1>=0) and (wolfboard[ti-1, tj]=move-1) then
              ti:=ti-1
            else if (tj+1<=9) and (wolfboard[ti, tj+1]=move-1) then
              tj:=tj+1
            else if (tj-1>=0) and (wolfboard[ti, tj-1]=move-1) then 
              tj:=tj-1;
            move:=move-1;
          end;end;
          if wolfboard[ish, jsh]>0 then 
          begin
            ekr[wx, wy]:=0;
            ekr[ti, tj]:=7;
            wx:= ti;
            wy:=tj;
     
      end;
end;
begin
  pred:=0;
  n:=10; 
  m:=10;
  sizex:=50;
  sizey:=50;
  pic[1]:=new picture ('kch.png');
  pic[2]:=new picture ('cherry.png');
  pic[3]:=new picture ('elka.png');
  pic[4]:=new picture ('flower.png');
  pic[5]:=new picture ('korzinka.png');
  pic[6]:=new picture ('ax.png');
  pic[7]:=new picture ('wolf.png');
  pic[1].transparent:=true;
  pic[2].transparent:=true;
  pic[3].transparent:=true;
  pic[4].transparent:=true;
  pic[5].transparent:=true;
  pic[6].transparent:=true;
  pic[7].transparent:=true;
  board(x, y, i, j);
  for i:=0 to 9 do begin
    for j:=0 to 9 do
      ekr[i,j]:=0;
  end;
  nw:=1;
  for k:=1 to nw do
  begin
    repeat i:=random(n); j:=random(m); until ekr[i, j]=0;
    ekr[i, j]:=7;
    wx:=i;
    wy:=j;
  end;                                                                 
  nelk:=20;
  for k:=1 to nelk do
  begin
    repeat 
      i:=random(n);
      j:=random(m);
    until ekr[i, j]=0;
    ekr[i, j]:=3;
  end;
  nch:=6;
  for k:=1 to nch do
  begin
    repeat 
      i:=random(n);
      j:=random(m);
    until ekr[i, j]=0;
    ekr[i, j]:=2;
  end;
  nkor:=1;
  for k:=1 to nkor do
  begin
    repeat 
      i:=random(n);
      j:=random(m);
    until ekr[i, j]=0;
    ekr[i, j]:=5;
  end;
  nax:=1;
  for k:=1 to nax do
  begin
    repeat 
      i:=random(n);
      j:=random(m);
    until ekr[i, j]=0;
    ekr[i, j]:=6;
  end;
  nfl:=6;
  for k:=1 to nfl do
  begin
    repeat 
      i:=random(n);
      j:=random(m);
    until ekr[i, j]=0;
    ekr[i, j]:=4;
  end;
  for i:=0 to n-1 do
    for j:=0 to m-1 do
      if ekr[i, j]<>0
    then pic[ekr[i, j]].draw (i*sizex+10, j*sizey, 30, 45);
    
    
    
    lockdrawing;
    for i:=0 to n-1 do
      for j:=0 to m-1 do
      if ekr[i, j]=1
    then begin
      ish:=i;
      jsh:=j;
    end;
      for i:=0 to n-1 do
        for j:=0 to m-1 do
          if ekr[i, j]=0
        then begin
          ish:=i;
          jsh:=j;
          break;
        end;
    repeat 
      onkeydown:=keydown;
      dj:=0;
      di:=0;
      case c of
        vk_up: begin dj:=-1; t:=t-1 end;
        vk_down: begin dj:=1; t:=t-1 end;
        vk_left: begin di:=-1;t:=t-1 end;
        vk_right: begin di:=1; t:=t-1 end;
      end;
      c:=0;
      if (ish+di<0) or (ish+di>n)
      then di:=0;
      if (j+dj<0) or (jsh+dj>m)
      then dj:=0;
      case ekr[ish+di, jsh+dj] of
        2: begin
            if pred=1
            then ekr[ish+di, jsh+dj]:=0;
            end;
        3: begin
          di:=0;
          dj:=0;
        end;
        4: begin
            if pred=1
            then ekr[ish+di, jsh+dj]:=0;
            end;
        5: begin
           if pred=0
           then begin
             ekr[ish+di, jsh+dj]:=0;
             pred:=1;
             end;
           end;
        6: begin
           if pred=0
           then begin
             ekr[ish+di, jsh+dj]:=0;
             pred:=2;
          end;
        end;
        7: begin
          if pred=2
          then begin
            ekr[ish+di, jsh+dj]:=0;
            wx:=-1;
            wy:=-1;
            pred:=0;
          end else begin
            di:=0; dj:=0;
        end;
        end;
        end;
      if t=0 
      then begin
        ish:=ish+di;
        jsh:=jsh+dj;
        pic[1].draw (ish*sizex+10, jsh*sizey+2, 30, 45);
        if (di<>0) or (dj<>0)
        then wolf;
        t:=1;
      end;
      board(x, y, i, j);
      for i:=0 to n-1 do
        for j:=0 to m-1 do
          if ekr[i, j]<>0
          then pic[ekr[i, j]].draw (i*sizex+10, j*sizey, 30, 45);
         pic[1].draw (ish*sizex+10, jsh*sizey+3, 30, 40);  
         pic[7].draw (wx*sizex+10, wy*sizey+5, 30, 35);
         textout(10, 510, 'инвентарь:');
         if pred=1
         then textout(80, 510, 'корзина');
         if pred=2
         then textout(80, 510, 'топор');
          redraw;
      clearwindow;
      if (wx=ish) and (wy=jsh) then 
         begin
           textout(125, 220, 'GAME OVER');
           redraw;
           sleep(3000);
         end;
    until i=101;
end.