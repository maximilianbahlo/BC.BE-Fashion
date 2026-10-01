namespace BeTerna.Fashion.Demo.POCs;
using Microsoft.DemoTool;
using BeTerna.Fashion.Demo.Core;

enumextension 5594410 "BE-Fashion POCs" extends "Contoso Demo Data Module"
{
    value(5241182; "BET FN POCs")
    {
        Caption = 'BE-POCs';
        Implementation = "Contoso Demo Data Module" = "BE-Fashion Core Impl";
        ObsoleteReason = 'This enum extension is now obsolete.';
        ObsoleteTag = '28.0';
        ObsoleteState = Pending;
    }
}