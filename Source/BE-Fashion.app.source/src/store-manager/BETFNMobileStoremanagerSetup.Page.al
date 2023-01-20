/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5407542 "BET FN Mob Storemanager Setup"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "BET FN Mob Storemanager Setup";
    Caption = 'Mobile Storemanager Setup';

    layout
    {
        area(Content)
        {
            field("Type of sorting"; Rec."Type of Sorting")
            {
                ApplicationArea = All;
                Caption = 'Type of sorting';
                ToolTip = 'Specifies how locations will be sorted in the inventory matrix.';
            }
            field("Allow Pr. Ship. Lbl Pb./Rest."; Rec."Allow Pr. Ship. Lbl Pb./Rest.")
            {
                ToolTip = 'Specifies the value of the Allow Print Shipping Label Pullback/Restacking field.';
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}