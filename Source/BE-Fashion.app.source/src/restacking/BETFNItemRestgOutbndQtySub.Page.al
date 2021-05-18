/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581075 "BET FN Item Restg OutbndQtySub"
{
    Caption = 'Item Restacking Outbound Quantities';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Item Restg Outbound Qty";

    layout
    {
        area(content)
        {
            repeater(Group1)
            {
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Code field.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Description field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Name field.';
                }
                field("Location Address"; Rec."Location Address")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Address field.';
                }
                field("Location City"; Rec."Location City")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location City field.';
                }
                field("Location Post Code"; Rec."Location Post Code")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Post Code field.';
                }
                field("Location Country/Region Code"; Rec."Location Country/Region Code")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Country/Region Code field.';
                }
                field(Inventory; Rec.Inventory)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Inventory field.';
                }
                field("Qty. in Transfer"; Rec."Qty. in Transfer")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. in Transfer (out) field.';
                }
                field("Quantity to Give Away (calc.)"; Rec."Quantity to Give Away (calc.)")
                {
                    Editable = false;
                    Style = Attention;
                    StyleExpr = TRUE;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity to Give Away (calculated) field.';
                }
                field("Quantity to Give Away"; Rec."Quantity to Give Away")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity to Give Away field.';
                }
                field("To Give Away"; Rec."To Give Away")
                {
                    Editable = NOT Rec."To Ignore";
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Give Away field.';
                }
                field("To Ignore"; Rec."To Ignore")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Ignore field.';
                }
                field("Sequence of Sorting"; Rec."Sequence of Sorting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sequence of Give Away field.';
                }
                field("Sales Rate Colour"; Rec."Sales Rate Colour")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Rate Colour field.';
                }
                field("First Receipt Date"; Rec."First Receipt Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the First Receipt Date field.';
                }
                field("No. of Weeks First Receipt"; Rec."No. of Weeks First Receipt")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. of Weeks First Receipt field.';
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Gross Sales Price field.';
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Direct Unit Cost field.';
                }
                field("Sales Margin"; Rec."Sales Margin")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Margin field.';
                }
                field("Sales Margin %"; Rec."Sales Margin %")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Margin % field.';
                }
                field("Cust. Price Group"; Rec."Cust. Price Group")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer Price Group field.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Only with Inventory")
            {
                Caption = 'Only with Inventory';
                Image = "Filter";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = NOT ShowOnlyRelevantLines_G;
                ApplicationArea = All;
                ToolTip = 'Only with Inventory.';

                trigger OnAction()
                begin
                    SetOnlyRelevant();
                end;
            }
            action("Show all Lines")
            {
                Caption = 'Show all Lines';
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = ShowOnlyRelevantLines_G;
                ApplicationArea = All;
                ToolTip = 'Show all Lines.';

                trigger OnAction()
                begin
                    ShowAllLines();
                end;
            }
        }
    }

    trigger OnModifyRecord(): Boolean
    begin
        Rec."Modified Manually" := true;
    end;

    trigger OnOpenPage()
    begin
        SetOnlyRelevant();
    end;

    var
        ShowOnlyRelevantLines_G: Boolean;

    local procedure FilterLines()
    begin
        if ShowOnlyRelevantLines_G then
            Rec.SetRange(Rec."To Ignore", false)
        else
            Rec.SetRange(Rec."To Ignore");
        CurrPage.Update();
    end;

    [Scope('OnPrem')]
    procedure SetOnlyRelevant()
    begin
        ShowOnlyRelevantLines_G := true;
        FilterLines();
    end;

    [Scope('OnPrem')]
    procedure ShowAllLines()
    begin
        ShowOnlyRelevantLines_G := false;
        FilterLines();
    end;
}

