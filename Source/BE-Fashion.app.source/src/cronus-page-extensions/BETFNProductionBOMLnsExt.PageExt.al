/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407868 "BET FN Production BOM Lns Ext" extends "Production BOM Lines"
{
    layout
    {
        addafter(Type)
        {
            field("BET FN Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item Category Code.';
                Visible = UseFNProductionHandling;
            }
        }

        addafter("No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the No. 2.';
                Visible = UseFNProductionHandling;
            }
        }

        addafter(Weight)
        {
            field("BET FN Will Be Provided"; Rec."BET FN Will Be Provided")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Will Be Provided.';
                Visible = UseFNProductionHandling;
            }
            field("BET FN Ingredient Vendor No"; Rec."BET FN Ingredient Vendor No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ingredient Vendor No.';
                Visible = UseFNProductionHandling;
            }
            field("BET FN Ingredient Vend Item No"; Rec."BET FN Ingredient Vend Item No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ingredient Vendor Item No.';
                Visible = UseFNProductionHandling;
            }
        }
    }

    var
        UseFNProductionHandling: Boolean;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if UseFNProductionHandling then
            Rec."BET FN Base BOM" := true;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        if UseFNProductionHandling then
            Rec."BET FN Base BOM" := true;
    end;

    trigger OnOpenPage()
    var
        BETFNProdHelpers: Codeunit "BET FN Prod Helpers";
    begin
        UseFNProductionHandling := BETFNProdHelpers.SetUseFNProductionHandling();
        if UseFNProductionHandling then begin
            Rec.FilterGroup(6);
            Rec.SetRange("BET FN Base BOM", true);
        end;
    end;
}
