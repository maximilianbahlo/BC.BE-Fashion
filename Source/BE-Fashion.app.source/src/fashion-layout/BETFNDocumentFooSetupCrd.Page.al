/// <summary>
/// [fashion-layout]
/// Modules: 
/// </summary>
page 5407827 "BET FN Document Foo Setup Crd"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Document Footer Setup';
    PageType = Card;
    SourceTable = "BET FN Document Footer Setup";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Report ID"; Rec."Report ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Report ID.';
                }
                field("Language Code"; Rec."Language Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Language Code.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
            }
            group(Texte)
            {
                Caption = 'Footer Texts';
                group("Spalte 1")
                {
                    Caption = 'Spalte 1';
                    field("Footer Column 1 Row 1"; Rec."Footer Column 1 Row 1")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 1 Row 1.';
                        Caption = 'Row 1';
                    }
                    field("Footer Column 1 Row 2"; Rec."Footer Column 1 Row 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 1 Row 2.';
                        Caption = 'Row 2';
                    }
                    field("Footer Column 1 Row 3"; Rec."Footer Column 1 Row 3")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 1 Row 3.';
                        Caption = 'Row 3';
                    }
                    field("Footer Column 1 Row 4"; Rec."Footer Column 1 Row 4")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 1 Row 4.';
                        Caption = 'Row 4';
                    }
                }
                group("Spalte 2")
                {
                    Caption = 'Spalte 2';
                    field("Footer Column 2 Row 1"; Rec."Footer Column 2 Row 1")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 2 Row 1.';
                        Caption = 'Row 1';
                    }
                    field("Footer Column 2 Row 2"; Rec."Footer Column 2 Row 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 2 Row 2.';
                        Caption = 'Row 2';
                    }
                    field("Footer Column 2 Row 3"; Rec."Footer Column 2 Row 3")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 2 Row 3.';
                        Caption = 'Row 3';
                    }
                    field("Footer Column 2 Row 4"; Rec."Footer Column 2 Row 4")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 2 Row 4.';
                        Caption = 'Row 4';
                    }
                }
                group("Spalte 3")
                {
                    Caption = 'Spalte 3';
                    field("Footer Column 3 Row 1"; Rec."Footer Column 3 Row 1")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 3 Row 1.';
                        Caption = 'Row 1';
                    }
                    field("Footer Column 3 Row 2"; Rec."Footer Column 3 Row 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 3 Row 2.';
                        Caption = 'Row 2';
                    }
                    field("Footer Column 3 Row 3"; Rec."Footer Column 3 Row 3")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 3 Row 3.';
                        Caption = 'Row 3';
                    }
                    field("Footer Column 3 Row 4"; Rec."Footer Column 3 Row 4")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 3 Row 4.';
                        Caption = 'Row 4';
                    }
                }
                group("Spalte 4")
                {
                    Caption = 'Spalte 4';
                    field("Footer Column 4 Row 1"; Rec."Footer Column 4 Row 1")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 4 Row 1.';
                        Caption = 'Row 1';
                    }
                    field("Footer Column 4 Row 2"; Rec."Footer Column 4 Row 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 4 Row 2.';
                        Caption = 'Row 2';
                    }
                    field("Footer Column 4 Row 3"; Rec."Footer Column 4 Row 3")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 4 Row 3.';
                        Caption = 'Row 3';
                    }
                    field("Footer Column 4 Row 4"; Rec."Footer Column 4 Row 4")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Footer Column 4 Row 4.';
                        Caption = 'Row 4';
                    }
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079223; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079224; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

