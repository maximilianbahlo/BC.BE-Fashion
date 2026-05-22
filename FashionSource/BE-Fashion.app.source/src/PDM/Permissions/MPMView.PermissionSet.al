namespace BeTerna.Fashion.PDM;

permissionset 5079412 "MPM - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Admeasurement Mon., View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Admeas Prod Dvlpmt" = R,
        tabledata "BET FN Admeas Prod Dvlpmt Ln" = R,
        tabledata "BET FN Admeas Prod Dvlpmt Txt" = R,
        tabledata "BET FN Admeas Prod Rcdg Hdr" = R,
        tabledata "BET FN Admeas Prod Rcdg Ln" = R,
        tabledata "BET FN Admeas Prod Rec Txt" = R,
        tabledata "BET FN PDM Cue" = R,
        tabledata "BET FN PDM Setup" = R;
}