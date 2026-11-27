/// <summary>
/// 
/// Modules: [cronus-enum-extensions]
/// </summary>
enumextension 5079210 "BET FN Report Sel. Usage Ext." extends "Report Selection Usage"
{
    value(5079200; "BET FN Pack.Rec.")
    {
        Caption = 'Package Received';
    }
    value(5079201; "BET FN Inh.Coll.")
    {
        Caption = 'In-house Collection';
    }
    value(5079202; "BET FN Req.Start")
    {
        Caption = 'Item Request Start';
    }
    value(5079203; "BET FN Req.Fail")
    {
        Caption = 'Item Request Fail';
    }
    value(5079204; "BET FN Commission")
    {
        Caption = 'Commission Settlement';
        ObsoleteState = Pending;
        ObsoleteReason = 'Use the BETFN Commission Settlement report usage from the BE-terna Fashion Commission app. Removed in 31.0.';
        ObsoleteTag = '29.0';
    }
}
