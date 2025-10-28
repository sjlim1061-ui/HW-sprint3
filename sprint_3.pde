float [] xx1,yy1,dd1,vx1,vy1;
float [] xx2,yy2,dd2,vx2,vy2;
float cx,cy,cd;
boolean []live1;
boolean []live2;
int N = 3, Nmax = 10, Ncatch1 = 0, Ncatch2 = 0;
void setup(){
  size(600,400);
  xx1 = new float[N];
  yy1 = new float[N];
  dd1 = new float[N];
  vx1 = new float[N];
  vy1 = new float[N];
  live1 = new boolean[N];
  xx2 = new float[N];
  yy2 = new float[N];
  dd2 = new float[N];
  vx2 = new float[N];
  vy2 = new float[N];
  live2 = new boolean[N];
  init();
  textSize(40);
}
void draw(){
  background(255,255,255);
  move();
  checkCatch1();
  checkCatch2();
  for(int i=0; i<N; i++){
  baseball(xx1[i],yy1[i],dd1[i],live1[i]);
  smile(xx2[i],yy2[i],dd2[i],live2[i]);
  }
  snoopy(cx,cy,cd);
}
void init(){
  for(int i=0; i<N; i++){
  xx1[i] = random(width);
  yy1[i] = random(height);
  vx1[i] = random(3,5);
  vy1[i] = random(3,5);
  dd1[i] = random(5,7);
  live1[i] = true;
  xx2[i] = random(width);
  yy2[i] = random(height);
  vx2[i] = random(3,5);
  vy2[i] = random(3,5);
  dd2[i] = random(5,7);
  live2[i] = true;
  }
  cd = 7;
  cx = random(width);
  cy = random(height);
  Ncatch1 = 0; Ncatch2 =0;
}
 void mouseDragged(){
  cx = mouseX;
  cy = mouseY;
}
void move(){
  for(int i=0; i<N; i++){
  xx1[i] += vx1[i];
  yy1[i] += vy1[i];
  if(xx1[i]<0 || xx1[i]>width) vx1[i] = -vx1[i];
  if(yy1[i]<0 || yy1[i]>height) vy1[i] = -vy1[i];
  xx2[i] += vx2[i];
  yy2[i] += vy2[i];
  if(xx2[i]<0 || xx2[i]>width) vx2[i] = -vx2[i];
  if(yy2[i]<0 || yy2[i]>height) vy2[i] = -vy2[i];
  }// for
}
void checkCatch1(){
  for(int i=0; i<N; i++){
  if(live1[i]){
    if(dist(xx1[i],yy1[i],cx,cy)<(dd1[i]+cd)*2){
      live1[i] = false;
      vx1[i] = vy1[i] = 0;
      Ncatch1++;
    } // dist
  } // live
  } // N
  text(int(Ncatch1+Ncatch2) + "/"+2*N,width-100,100);
}
void checkCatch2(){
  for(int i=0; i<N; i++){
  if(live2[i]){
    if(dist(xx2[i],yy2[i],cx,cy)<(dd2[i]+cd)*2){
      live2[i] = false;
      vx2[i] = vy2[i] = 0;
      Ncatch2++;
    } // dist
  } // live
  } // N
  text(int(Ncatch2+Ncatch1) + "/"+2*N,width-100,100);
}
