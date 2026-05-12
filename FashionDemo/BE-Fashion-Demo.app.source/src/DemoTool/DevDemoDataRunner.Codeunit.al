namespace BeTerna.Fashion.Demo.Tool;

using BeTerna.Fashion.Demo.Sales;

codeunit 5399162 "Dev Demo Data Runner"
{
    Access = Internal;

    trigger OnRun()
    var
        CreateBatchSetup: Codeunit "Create Pick Prop Batch Setup";
        CreatePickPropOrders: Codeunit "Create Pick Prop Sales Orders";
    begin
        CreateBatchSetup.Run();
        CreatePickPropOrders.Run();
    end;
}
