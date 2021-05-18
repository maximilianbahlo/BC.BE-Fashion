/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581080 "BET FN Item Restg Scan RqstSub"
{
    Caption = 'Item Restacking Scan Requests';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Item Restg Scan Request";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("From Location Code"; Rec."From Location Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location Code field.';
                }
                field("From Source Company"; Rec."From Source Company")
                {
                    Editable = false;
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
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location Code field.';
                }
                field("To Source Company"; Rec."To Source Company")
                {
                    Editable = false;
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
                field("Sub Document No."; Rec."Sub Document No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sub Document No. field.';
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
                field("Scan started from User"; Rec."Scan started from User")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan started from User field.';
                }
                field("Scan started Date"; Rec."Scan started Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan started Date field.';
                }
                field("Scan started Time"; Rec."Scan started Time")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan started Time field.';
                }
                field("Scan finished"; Rec."Scan finished")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan finished field.';
                }
                field("Scan finished from User"; Rec."Scan finished from User")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan finished from User field.';
                }
                field("Scan finished Date"; Rec."Scan finished Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan finished Date field.';
                }
                field("Scan finished Time"; Rec."Scan finished Time")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scan finished Time field.';
                }
            }
        }
    }

    actions
    {
    }
}

