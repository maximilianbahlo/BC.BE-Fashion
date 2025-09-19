namespace BeTerna.Fashion.Foundation;

permissionset 5079283 "Foundation - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Foundation, Setup';
    Permissions =
        tabledata "BET FN Barcode Key EAN" = RIMD,
        tabledata "BET FN Document Footer Setup" = RIMD,
        tabledata "BET FN Feature Key" = RM,
        tabledata "BET FN Notification Tmplt Hdr" = RIMD,
        tabledata "BET FN Notif Temp Rcpt Assgd" = RIMD,
        tabledata "BET FN Notification Use Setup" = RIMD,
        tabledata "BET FN Fashion Setup" = RIMD,
        tabledata "BET FN Advanced Text Mgt Tab" = RIMD,
        tabledata "BET FN Advanced Text Mgt Cat" = RIMD,
        tabledata "BET FN Adv Txt Mgt Tab Cat" = RIMD,
        tabledata "BET FN User Chart Period Setup" = RIMD,
        tabledata "BET FN Control Line Co Setup" = RIMD;
}