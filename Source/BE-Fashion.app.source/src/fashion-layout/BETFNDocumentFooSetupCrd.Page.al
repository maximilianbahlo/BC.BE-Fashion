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
        area(Content)
        {
            group(Allgemein)
            {
                field("Report ID"; Rec."Report ID")
                {
                    ToolTip = 'Specifies the Report ID.';
                }
                field("Language Code"; Rec."Language Code")
                {
                    ToolTip = 'Specifies the Language Code.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ToolTip = 'Specifies the Country/Region Code.';
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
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
                        ToolTip = 'Specifies the Footer Column 1 Row 1.';
                        Caption = 'Row 1';
                    }
                    field("Footer Column 1 Row 2"; Rec."Footer Column 1 Row 2")
                    {
                        ToolTip = 'Specifies the Footer Column 1 Row 2.';
                        Caption = 'Row 2';
                    }
                    field("Footer Column 1 Row 3"; Rec."Footer Column 1 Row 3")
                    {
                        ToolTip = 'Specifies the Footer Column 1 Row 3.';
                        Caption = 'Row 3';
                    }
                    field("Footer Column 1 Row 4"; Rec."Footer Column 1 Row 4")
                    {
                        ToolTip = 'Specifies the Footer Column 1 Row 4.';
                        Caption = 'Row 4';
                    }
                }
                group("Spalte 2")
                {
                    Caption = 'Spalte 2';
                    field("Footer Column 2 Row 1"; Rec."Footer Column 2 Row 1")
                    {
                        ToolTip = 'Specifies the Footer Column 2 Row 1.';
                        Caption = 'Row 1';
                    }
                    field("Footer Column 2 Row 2"; Rec."Footer Column 2 Row 2")
                    {
                        ToolTip = 'Specifies the Footer Column 2 Row 2.';
                        Caption = 'Row 2';
                    }
                    field("Footer Column 2 Row 3"; Rec."Footer Column 2 Row 3")
                    {
                        ToolTip = 'Specifies the Footer Column 2 Row 3.';
                        Caption = 'Row 3';
                    }
                    field("Footer Column 2 Row 4"; Rec."Footer Column 2 Row 4")
                    {
                        ToolTip = 'Specifies the Footer Column 2 Row 4.';
                        Caption = 'Row 4';
                    }
                }
                group("Spalte 3")
                {
                    Caption = 'Spalte 3';
                    field("Footer Column 3 Row 1"; Rec."Footer Column 3 Row 1")
                    {
                        ToolTip = 'Specifies the Footer Column 3 Row 1.';
                        Caption = 'Row 1';
                    }
                    field("Footer Column 3 Row 2"; Rec."Footer Column 3 Row 2")
                    {
                        ToolTip = 'Specifies the Footer Column 3 Row 2.';
                        Caption = 'Row 2';
                    }
                    field("Footer Column 3 Row 3"; Rec."Footer Column 3 Row 3")
                    {
                        ToolTip = 'Specifies the Footer Column 3 Row 3.';
                        Caption = 'Row 3';
                    }
                    field("Footer Column 3 Row 4"; Rec."Footer Column 3 Row 4")
                    {
                        ToolTip = 'Specifies the Footer Column 3 Row 4.';
                        Caption = 'Row 4';
                    }
                }
                group("Spalte 4")
                {
                    Caption = 'Spalte 4';
                    field("Footer Column 4 Row 1"; Rec."Footer Column 4 Row 1")
                    {
                        ToolTip = 'Specifies the Footer Column 4 Row 1.';
                        Caption = 'Row 1';
                    }
                    field("Footer Column 4 Row 2"; Rec."Footer Column 4 Row 2")
                    {
                        ToolTip = 'Specifies the Footer Column 4 Row 2.';
                        Caption = 'Row 2';
                    }
                    field("Footer Column 4 Row 3"; Rec."Footer Column 4 Row 3")
                    {
                        ToolTip = 'Specifies the Footer Column 4 Row 3.';
                        Caption = 'Row 3';
                    }
                    field("Footer Column 4 Row 4"; Rec."Footer Column 4 Row 4")
                    {
                        ToolTip = 'Specifies the Footer Column 4 Row 4.';
                        Caption = 'Row 4';
                    }
                }
            }
            group("Picture")
            {
                Caption = 'Picture';

                field("Picture MS"; Rec."Picture MS")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Picture field.';

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field("Picture Updated"; Rec."Picture Updated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Picture Updated field.';
                    Editable = false;
                }
                field("Picture Exists"; Rec."Picture Exists")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Picture Exists field.';
                    Editable = false;
                }
            }
            group("PictureResult")
            {
                Caption = 'Picture Preview';
                Visible = (Rec.type = Rec.type::Picture);
                part("Preview"; "BET FN Document Foo Set Prev")
                {
                    ApplicationArea = All;
                    Editable = false;
                    SubPageLink = "Report ID" = field("Report ID"), "Language Code" = field("Language Code"), "Country/Region Code" = field("Country/Region Code");
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079223; Links)
            {
            }
            systempart(Control5079224; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Upload Footer Picture")
            {
                ApplicationArea = All;
                Caption = 'Upload Footer Picture';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Upload Footer Picture.';

                trigger OnAction()
                var
                    BETFNFashionLayoutMgt: Codeunit "BET FN Fashion Layout Mgt";
                begin
                    BETFNFashionLayoutMgt.UploadFileEx(Rec);
                    CurrPage.Update();
                end;
            }
            action("Delete Footer Picture")
            {
                ApplicationArea = All;
                Caption = 'Delete Footer Picture';
                Ellipsis = true;
                Image = Delete;
                ToolTip = 'Delete Footer Picture.';

                trigger OnAction()
                var
                    BETFNFashionLayoutMgt: Codeunit "BET FN Fashion Layout Mgt";
                begin
                    BETFNFashionLayoutMgt.DeleteMedia(Rec);
                    CurrPage.Update();
                end;
            }
        }
        area(Promoted)
        {
            actionref("Upload Footer Picture_Promoted"; "Upload Footer Picture")
            {
            }
            actionref("Delete Footer Picture_Promoted"; "Delete Footer Picture")
            {
            }
        }
    }
}

