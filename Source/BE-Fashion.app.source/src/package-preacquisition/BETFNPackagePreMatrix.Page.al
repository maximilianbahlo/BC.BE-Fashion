page 5581068 "BET FN Package Pre. Matrix"
{
    Caption = 'Package Preacquisition Matrix';
    PageType = Worksheet;
    SourceTable = "BET FN Package Preacqu. Matrix";
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which type of information the line shows.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = true;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the colour of the matrix line.';
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size run of the matrix line.';
                    Editable = false;
                }
                field("No. of Packages"; Rec."No. of Packages")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how many of these packages are assigned to this preacquisition.';
                    Editable = GeneralFielsEditable;
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateNoOfPackages(Rec, xRec, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                      TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes);
                    end;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which total quantity these packages have.';
                    Editable = false;
                    StyleExpr = MatrixFieldStyle;
                }
                field(Lenght; Rec.Lenght)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which default length the packages should have in cm.';
                    Editable = GeneralFielsEditable;
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidatePackageInfo(Rec, TempBETFNPackagePreIntP, Rec.FieldNo(Lenght));
                    end;
                }
                field(Width; Rec.Width)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which default width the packages should have in cm.';
                    Editable = GeneralFielsEditable;
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidatePackageInfo(Rec, TempBETFNPackagePreIntP, Rec.FieldNo(Width));
                    end;
                }
                field(Height; Rec.Height)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which default height the packages should have in cm.';
                    Editable = GeneralFielsEditable;
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidatePackageInfo(Rec, TempBETFNPackagePreIntP, Rec.FieldNo(Height));
                    end;
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which net weight the packages should have in kg.';
                    Editable = GeneralFielsEditable;
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidatePackageInfo(Rec, TempBETFNPackagePreIntP, Rec.FieldNo("Net Weight"));
                    end;
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which gross weight the packages should have in kg.';
                    Editable = GeneralFielsEditable;
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidatePackageInfo(Rec, TempBETFNPackagePreIntP, Rec.FieldNo("Gross Weight"));
                    end;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 1 field.';
                    Visible = Field1Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 1);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 1", xRec."Field 1", Rec.Fieldno("Field 1"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 2 field.';
                    Visible = Field2Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 2);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 2", xRec."Field 2", Rec.Fieldno("Field 2"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 3 field.';
                    Visible = Field3Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 3);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 3", xRec."Field 3", Rec.Fieldno("Field 3"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 4 field.';
                    Visible = Field4Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 4);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 4", xRec."Field 4", Rec.Fieldno("Field 4"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 5 field.';
                    Visible = Field5Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 5);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 5", xRec."Field 5", Rec.Fieldno("Field 5"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 6 field.';
                    Visible = Field6Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 6);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 6", xRec."Field 6", Rec.Fieldno("Field 6"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 7 field.';
                    Visible = Field7Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 7);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 7", xRec."Field 7", Rec.Fieldno("Field 7"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 8 field.';
                    Visible = Field8Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 8);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 8", xRec."Field 8", Rec.Fieldno("Field 8"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 9 field.';
                    Visible = Field9Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 9);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 9", xRec."Field 9", Rec.Fieldno("Field 9"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 10 field.';
                    Visible = Field10Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 10);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 10", xRec."Field 10", Rec.Fieldno("Field 10"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 11 field.';
                    Visible = Field11Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 11);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 11", xRec."Field 11", Rec.Fieldno("Field 11"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 12 field.';
                    Visible = Field12Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 12);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 12", xRec."Field 12", Rec.Fieldno("Field 12"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 13 field.';
                    Visible = Field13Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 13);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 13", xRec."Field 13", Rec.Fieldno("Field 13"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 14 field.';
                    Visible = Field14Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 14);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 14", xRec."Field 14", Rec.Fieldno("Field 14"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 15 field.';
                    Visible = Field15Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 15);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 15", xRec."Field 15", Rec.Fieldno("Field 15"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 16 field.';
                    Visible = Field16Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 16);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 16", xRec."Field 16", Rec.Fieldno("Field 16"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 17 field.';
                    Visible = Field17Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 17);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 17", xRec."Field 17", Rec.Fieldno("Field 17"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 18 field.';
                    Visible = Field18Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 18);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 18", xRec."Field 18", Rec.Fieldno("Field 18"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 19 field.';
                    Visible = Field19Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 19);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 19", xRec."Field 19", Rec.Fieldno("Field 19"));
                        CurrPage.Update(false);
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Field 20 field.';
                    Visible = Field20Visible;
                    Editable = MatrixFieldsEditable;
                    StyleExpr = MatrixFieldStyle;
                    CaptionClass = GetCaption(Rec, 20);
                    trigger OnValidate()
                    begin
                        BETFNPackagePreMatrixMgt.ValidateMatrixField(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine,
                                                                     TempBETFNPackagePreIntP, TempBETFNSizeRunsTotal, Sizes, Rec."Field 20", xRec."Field 20", Rec.Fieldno("Field 20"));
                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Initialize)
            {
                Caption = 'Initialize';
                ApplicationArea = All;
                ToolTip = 'The matrix is initialized based on the information from the packaging units.';
                Image = Action;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    BETFNPackagePreMatrixMgt.InitializeMatrix(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreacquLot, TempBETFNPackagePreIntP,
                                                              TempBETFNPackagePreVariant, TempBETFNPackagePreacquLine, TempBETFNSizeRunsTotal, Sizes);
                end;
            }

            action(NewLine)
            {
                Caption = 'New Line';
                ApplicationArea = All;
                ToolTip = 'Adds a new package line at the end of the list.';
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    BETFNPackagePreMatrixMgt.CreateNewPackageLine(Rec, BETFNPackagePreacquHeader, TempBETFNPackagePreIntP);
                end;
            }

            action(DeletePackage)
            {
                Caption = 'Delete Line';
                ApplicationArea = All;
                ToolTip = 'Deletes the selected package line.';
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    BETFNPackagePreMatrixMgt.DeletePackageLine(Rec, TempBETFNPackagePreacquUnit, TempBETFNPackagePreacquLot, TempBETFNPackagePreVariant, TempBETFNPackagePreIntP,
                                                               TempBETFNPackagePreacquLine, TempBETFNSizeRunsTotal, Sizes);
                end;
            }

            action(Previous)
            {
                Caption = 'Previous';
                ApplicationArea = All;
                ToolTip = 'Loads the previous set of sizes into the matrix.';
                Image = PreviousSet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    BETFNPackagePreMatrixMgt.SwitchMatrixVision(BETFNPackagePreacquHeader, Rec, TempBETFNPackagePreacquUnit, TempBETFNPackagePreacquLot, TempBETFNPackagePreVariant,
                                                                TempBETFNPackagePreacquLine, TempBETFNSizeRunsTotal, Sizes, FromSizeNo, ToSizeNo, false);
                    SetVisible();
                end;
            }

            action(Next)
            {
                Caption = 'Next';
                ApplicationArea = All;
                ToolTip = 'Loads the next set of sizes into the matrix.';
                Image = NextSet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    BETFNPackagePreMatrixMgt.SwitchMatrixVision(BETFNPackagePreacquHeader, Rec, TempBETFNPackagePreacquUnit, TempBETFNPackagePreacquLot, TempBETFNPackagePreVariant,
                                                                TempBETFNPackagePreacquLine, TempBETFNSizeRunsTotal, Sizes, FromSizeNo, ToSizeNo, true);
                    SetVisible();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        BETFNPackagePreMatrixMgt.CreateMatrix(Rec, BETFNPackagePreacquHeader, TempBETFNSizeRunsTotal, Sizes, TempBETFNPackagePreacquUnit, TempBETFNPackagePreacquLot,
                                              TempBETFNPackagePreVariant, TempBETFNPackagePreIntP, TempBETFNPackagePreacquLine, FromSizeNo, ToSizeNo);
        SetVisible();
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyle(Rec);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetEditable(Rec);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = Action::LookupOK then
            BETFNPackagePreMatrixMgt.DisbandMatrix(BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreacquLot, TempBETFNPackagePreVariant,
                                                   TempBETFNPackagePreIntP, TempBETFNPackagePreacquLine);
    end;

    var
        BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
        TempBETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit" temporary;
        TempBETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot" temporary;
        TempBETFNPackagePreVariant: Record "BET FN Package Pre. Variant" temporary;
        TempBETFNPackagePreIntP: Record "BET FN Package Pre. Int. P." temporary;
        TempBETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line" temporary;
        TempBETFNSizeRunsTotal: Record "BET FN Size Runs Total" temporary;
        BETFNPackagePreMatrixMgt: Codeunit "BET FN Package Pre. Matrix Mgt";
        MatrixFieldStyle: Text;
        Sizes: array[10, 20] of Code[10];
        FromSizeNo: Integer;
        ToSizeNo: Integer;
        GeneralFielsEditable: Boolean;
        MatrixFieldsEditable: Boolean;
        Field1Visible: Boolean;
        Field2Visible: Boolean;
        Field3Visible: Boolean;
        Field4Visible: Boolean;
        Field5Visible: Boolean;
        Field6Visible: Boolean;
        Field7Visible: Boolean;
        Field8Visible: Boolean;
        Field9Visible: Boolean;
        Field10Visible: Boolean;
        Field11Visible: Boolean;
        Field12Visible: Boolean;
        Field13Visible: Boolean;
        Field14Visible: Boolean;
        Field15Visible: Boolean;
        Field16Visible: Boolean;
        Field17Visible: Boolean;
        Field18Visible: Boolean;
        Field19Visible: Boolean;
        Field20Visible: Boolean;

    procedure SetPackageHeader(BETFNPackagePreacquHeader2: Record "BET FN Package Preacqu. Header")
    begin
        BETFNPackagePreacquHeader := BETFNPackagePreacquHeader2;
    end;

    local procedure SetEditable(BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix")
    begin
        GeneralFielsEditable := BETFNPackagePreacquMatrix."Line Type" = BETFNPackagePreacquMatrix."Line Type"::Package;
        MatrixFieldsEditable := BETFNPackagePreacquMatrix."Line Type" in [BETFNPackagePreacquMatrix."Line Type"::"Quantity to Pack", BETFNPackagePreacquMatrix."Line Type"::Package];
    end;

    local procedure SetVisible()
    var
        Index: Integer;
        Index2: Integer;
        NoOfRows: Integer;
    begin
        // Anzahl der gefüllten Spalten im Größenarray ermitteln
        for Index := 1 to ArrayLen(Sizes, 1) do
            for Index2 := 1 to ArrayLen(Sizes, 2) do
                if Sizes[Index, Index2] <> '' then
                    if Index2 > NoOfRows then
                        NoOfRows := Index2;

        Field1Visible := NoOfRows >= 1;
        Field2Visible := NoOfRows >= 2;
        Field3Visible := NoOfRows >= 3;
        Field4Visible := NoOfRows >= 4;
        Field5Visible := NoOfRows >= 5;
        Field6Visible := NoOfRows >= 6;
        Field7Visible := NoOfRows >= 7;
        Field8Visible := NoOfRows >= 8;
        Field9Visible := NoOfRows >= 9;
        Field10Visible := NoOfRows >= 10;
        Field11Visible := NoOfRows >= 11;
        Field12Visible := NoOfRows >= 12;
        Field13Visible := NoOfRows >= 13;
        Field14Visible := NoOfRows >= 14;
        Field15Visible := NoOfRows >= 15;
        Field16Visible := NoOfRows >= 16;
        Field17Visible := NoOfRows >= 17;
        Field18Visible := NoOfRows >= 18;
        Field19Visible := NoOfRows >= 19;
        Field20Visible := NoOfRows >= 20;
    end;

    local procedure SetStyle(BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix")
    begin
        case BETFNPackagePreacquMatrix."Line Type" of
            BETFNPackagePreacquMatrix."Line Type"::"Quantity to Pack":
                MatrixFieldStyle := 'Strong';
            BETFNPackagePreacquMatrix."Line Type"::"Outstanding Qty. to Pack":
                MatrixFieldStyle := 'Attention';
            BETFNPackagePreacquMatrix."Line Type"::"Quantity Packed":
                MatrixFieldStyle := 'Favorable';
            else
                MatrixFieldStyle := 'Standard';
        end;
    end;

    local procedure GetCaption(BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; FieldIndex: Integer): Text
    begin
        if TempBETFNSizeRunsTotal.Get(BETFNPackagePreacquMatrix."Size Run") then
            if Sizes[TempBETFNSizeRunsTotal."Size Run Group Sequence", FieldIndex] <> '' then
                exit(Sizes[TempBETFNSizeRunsTotal."Size Run Group Sequence", FieldIndex])
            else
                exit('');
    end;
}
