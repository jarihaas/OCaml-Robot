#include "Controlador_MR1.h"

MR1 robo;

float P0[4] = {164, 226, 68, -64}; 
float P1[4] = {192, -210, 172, -2}; 

char receivedChar;
boolean newData = false;

void setup() {
    Serial.begin(115200);
    Serial.println("<Arduino is ready>");
    robo.inicializar_Prog();
}

void loop() {
    recvOneChar();
    showNewData();
}

void recvOneChar() {
    if (Serial.available() > 0) {
        char c = Serial.read();

        if (c == 'a') {
            int VEL1 = 40;

            robo.PTP(P1, VEL1);
            delay(500);
            robo.PTP(P0, VEL1);
            robo.checarTemp();
            delay(3000);
        }
    }
}

void showNewData() {
    if (newData == true) {
        newData = false;
    }
}
