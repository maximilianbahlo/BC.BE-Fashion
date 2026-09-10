enum 5079423 "BET FN Universal Scan Process" implements BETFNScanProcessDefinition
{
    Extensible = true;
    Caption = 'Universal Scan Process';
    Access = Public;
    DefaultImplementation = BETFNScanProcessDefinition = "BET FN MDE Default Process Def";

    value(0; "Default")
    {
        Caption = 'Default';
        Implementation = BETFNScanProcessDefinition = "BET FN MDE Default Process Def";
    }
    value(1; "Put Away")
    {
        Caption = 'Put Away';
        Implementation = BETFNScanProcessDefinition = "BET FN MDE PutAway Process Def";
    }
    value(2; "Free Put Away")
    {
        Caption = 'Free Put Away';
        Implementation = BETFNScanProcessDefinition = "BET FN MDE FreePutAway Pro Def";
    }
    value(3; "Free Take")
    {
        Caption = 'Free Take';
        Implementation = BETFNScanProcessDefinition = "BET FN MDE FreeTake Pro Def";
    }
    value(4; "Scan Warehouse Receipt")
    {
        Caption = 'Warehouse Receipt';
        Implementation = BETFNScanProcessDefinition = "BET FN MDE Scan Whse Pro Def";
    }
}
