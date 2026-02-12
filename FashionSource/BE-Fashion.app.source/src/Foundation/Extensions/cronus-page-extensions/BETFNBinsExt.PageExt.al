/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407690 "BET FN Bins Ext" extends Bins
{
    layout
    {
        modify("Zone Code")
        {
            Visible = true;
        }

        modify("Bin Type Code")
        {
            Visible = true;
        }

        addbefore("Bin Type Code")
        {
            field("BET FN Bin Level 1"; Rec."BET FN Bin Level 1")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Bin Level 2"; Rec."BET FN Bin Level 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Bin Level 3"; Rec."BET FN Bin Level 3")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Bin Level 4"; Rec."BET FN Bin Level 4")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Bin Level 5"; Rec."BET FN Bin Level 5")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Bin Level 6"; Rec."BET FN Bin Level 6")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addlast(Control1)
        {
            field("BET FN Last Physical Invt Date"; Rec."BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Last Physical Invt User"; Rec."BET FN Last Physical Invt User")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Last Physical Invt Time"; Rec."BET FN Last Physical Invt Time")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN No Of Bin Contents"; Rec."BET FN No Of Bin Contents")
            {
                ApplicationArea = All;
            }
        }
    }
}
