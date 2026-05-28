#include "Controlador_MR1.h"

MR1 robo;

float P0[4] = {X0,  Y0, Z0, R0};
float P1[4] = {192, -210, 172, -2}; 

char receivedChar;

void setup() {
    Serial.begin(115200);
    Serial.println("<Arduino is ready>");
    robo.inicializar_Prog();
}

void loop() {
    recvOneChar();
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
