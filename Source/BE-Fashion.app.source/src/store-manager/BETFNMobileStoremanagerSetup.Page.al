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
            field("Price Mgt Compl Date Formula"; Rec."Price Mgt Compl Date Formula")
            {
                ToolTip = 'Specifies the value of the Price Mgt Completed Date Formula field.';
            }
            field("Pull Backs Compl Date Formula"; Rec."Pull Backs Compl Date Formula")
            {
                ToolTip = 'Specifies the value of the Pull Backs Completed Date Formula field.';
            }
            field("Restacking Compl Date Formula"; Rec."Restacking Compl Date Formula")
            {
                ToolTip = 'Specifies the value of the Restacking Completed Date Formula field.';
            }
            field("Default Label Type"; Rec."Default Label Type")
            {
                ToolTip = 'Specifies the label type that is used for label print jobs created via the role center.';
            }
            field("Show Inventory"; Rec."Show Inventory")
            {
                ToolTip = 'Specifies if the inventory will be calculated.';
            }
            field("Show Warehouse Receipt tiles"; Rec."Show Warehouse Receipt tiles")
            {
                ToolTip = 'Specifies if Warehouse Receipt tiles will be shown in the Role Center.';
            }
            field("Show Transfer Order tiles"; Rec."Show Transfer Order tiles")
            {
                ToolTip = 'Specifies if Transfer Order tiles will be shown in the Role Center.';
            }
            field("Show Scan Check WR tiles"; Rec."Show Scan Check WR tiles")
            {
                ToolTip = 'Specifies if Scan Check (Warehouse Receipt) tiles will be shown in the Role Center.';
            }
            field("Show Scan Check TO tiles"; Rec."Show Scan Check TO tiles")
            {
                ToolTip = 'Specifies if Scan Check (Transfer Order) tiles will be shown in the Role Center.';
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