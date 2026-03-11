/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079232 "BET FN Warehouse Mvmt Subp Ext" extends "Warehouse Movement Subform"
{
    layout
    {
        modify(Description)
        {
            Visible = false;
        }

        modify("Due Date")
        {
            Visible = false;
        }

        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter("Variant Code")
        {
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                Editable = false;
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                Editable = false;
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                Editable = false;
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                Editable = false;
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                Editable = false;
                ApplicationArea = All;
            }
        }

        addafter(Cubage)
        {
            field("BET FN SystemCreatedBy"; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemCreatedBy))
            {
                ApplicationArea = All;
                Caption = 'Created by User';
                ToolTip = 'Specifies the user who created the record.';
                Editable = false;
                Visible = false;
            }
            field("BET FN SystemCreatedAt"; Rec.SystemCreatedAt)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the date and time when the record was created.';
                Editable = false;
                Visible = false;
            }

            field("BET FN Create From User"; Rec."BET FN Create From User")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#47981 Pending removal - use SystemCreatedBy (will be removed on version 30.4)';
                ObsoleteTag = '27.4';
            }
            field("BET FN Create Date"; Rec."BET FN Create Date")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#47981 Pending removal - use SystemCreatedAt (will be removed on version 30.4)';
                ObsoleteTag = '27.4';
            }
            field("BET FN Create Time"; Rec."BET FN Create Time")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#47981 Pending removal - use SystemCreatedAt (will be removed on version 30.4)';
                ObsoleteTag = '27.4';
            }
        }
    }

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";
}
