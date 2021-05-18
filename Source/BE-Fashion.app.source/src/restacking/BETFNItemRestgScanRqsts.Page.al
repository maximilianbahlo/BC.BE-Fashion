/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581079 "BET FN Item Restg Scan Rqsts"
{
    Caption = 'Item Restacking Scan Requests';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Item Restg Scan Request";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Sub Document No."; Rec."Sub Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sub Document No. field.';
                }
                field("From Location Code"; Rec."From Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location Code field.';
                }
                field("From Source Company"; Rec."From Source Company")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Source Company field.';
                }
                field("From Location Name"; Rec."From Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location Name field.';
                }
                field("From Location Address"; Rec."From Location Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location Address field.';
                }
                field("From Location City"; Rec."From Location City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location City field.';
                }
                field("From Location Post Code"; Rec."From Location Post Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location Post Code field.';
                }
                field("From Location Coun./Reg. Code"; Rec."From Location Coun./Reg. Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location Country/Region Code field.';
                }
                field("To Location Code"; Rec."To Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location Code field.';
                }
                field("To Source Company"; Rec."To Source Company")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Source Company field.';
                }
                field("To Location Name"; Rec."To Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location Name field.';
                }
                field("To Location Address"; Rec."To Location Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location Address field.';
                }
                field("To Location City"; Rec."To Location City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location City field.';
                }
                field("To Location Post Code"; Rec."To Location Post Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location Post Code field.';
                }
                field("To Location Coun./Reg. Code"; Rec."To Location Coun./Reg. Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location Country/Region Code field.';
                }
                field("Scan Request Printed"; Rec."Scan Request Printed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan Request Printed field.';
                }
                field("Scan started"; Rec."Scan started")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan started field.';
                }
                field("Scan started Date"; Rec."Scan started Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan started Date field.';
                }
                field("Scan finished"; Rec."Scan finished")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan finished field.';
                }
                field("Scan finished Date"; Rec."Scan finished Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan finished Date field.';
                }
                field("Document finished"; Rec."Document finished")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Finished field.';
                }
            }
        }
    }

    actions
    {
    }
}

