page 5581064 "BET FN Package Pre. Setup"
{
    PageType = Card;
    SourceTable = "BET FN Package Pre. Setup";
    Caption = 'Package Preacquisition Setup';
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Administration;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Package Preacquisition Nos."; Rec."Package Preacquisition Nos.")
                {
                }

                field("Whse. Receipt Package Nos."; Rec."Whse. Receipt Package Nos.")
                {
                }

                field("Whse. Receipt Freight Nos."; Rec."Whse. Receipt Freight Nos.")
                {
                }

                field("Print Package Label"; Rec."Print Package Label")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then
            Rec.Insert();
    end;

}
