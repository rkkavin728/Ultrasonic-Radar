import processing.serial.*;

Serial myPort;
float distance = -1;
float smoothDist = 0;
float maxRange = 100;   // screen la kaattura max distance (cm)

void setup() {
  size(800, 500);

  println(Serial.list());   // available ports print aagum

  // Unga Arduino port index maathunga (console la paarunga)
  myPort = new Serial(this, Serial.list()[0], 9600);
  myPort.bufferUntil('\n');

  textAlign(CENTER, CENTER);
}

void draw() {
  background(20);

  // Distance valid ah irundha smooth pannu
  if (distance > 0) {
    smoothDist = lerp(smoothDist, distance, 0.2);
  }

  // Color: kitta = red, dhoora = green
  color c;
  if (distance < 0) {
    c = color(120);
  } else if (distance < 20) {
    c = color(255, 50, 50);
  } else if (distance < 50) {
    c = color(255, 180, 0);
  } else {
    c = color(0, 220, 100);
  }

  // Title
  fill(255);
  textSize(28);
  text("Ultrasonic Distance Monitor", width/2, 40);

  // Distance text
  fill(c);
  textSize(80);
  if (distance < 0) {
    text("No Object", width/2, 150);
  } else {
    text(nf(distance, 0, 1) + " cm", width/2, 150);
  }

  // Bar background
  noFill();
  stroke(255);
  strokeWeight(2);
  rect(100, 260, 600, 50, 10);

  // Bar fill (kitta irundha bar kammi, dhoora irundha adhigam)
  noStroke();
  fill(c);
  float barW = map(constrain(smoothDist, 0, maxRange), 0, maxRange, 0, 600);
  if (distance > 0) rect(100, 260, barW, 50, 10);

  // Scale labels
  fill(200);
  textSize(16);
  text("0 cm", 100, 335);
  text(int(maxRange) + " cm", 700, 335);

  // Danger warning
  if (distance > 0 && distance < 20) {
    fill(255, 50, 50);
    textSize(40);
    text("DANGER! OBJECT TOO CLOSE", width/2, 430);
  }
}

void serialEvent(Serial p) {
  String data = p.readStringUntil('\n');
  if (data != null) {
    data = trim(data);
    try {
      distance = float(data);
    } catch (Exception e) {
      // thappana data vandha ignore
    }
  }
}
