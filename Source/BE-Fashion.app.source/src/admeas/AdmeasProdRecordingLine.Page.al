/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5407796 "Admeas. Prod. Recording Line"
{
    // beterna FD 25.07.17  - FieldEmphasis

    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Admeas. Prod. Recording Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Admeasurement Code"; Rec."Admeasurement Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Admeasurement Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Tolerance; Rec.Tolerance)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tolerance.';
                    Editable = false;
                }
                field("Reference 1"; Rec."Reference 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 1.';
                    CaptionClass = GetCaptionClassValue(1, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 1"; Rec."Size 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 1.';
                    CaptionClass = GetCaptionClassValue(1, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 1"; Rec."Difference 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 1.';
                    CaptionClass = GetCaptionClassValue(1, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize01Style_G;
                }
                field("Reference 2"; Rec."Reference 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 2.';
                    CaptionClass = GetCaptionClassValue(2, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 2"; Rec."Size 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 2.';
                    CaptionClass = GetCaptionClassValue(2, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 2"; Rec."Difference 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 2.';
                    CaptionClass = GetCaptionClassValue(2, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize02Style_G;
                }
                field("Reference 3"; Rec."Reference 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 3.';
                    CaptionClass = GetCaptionClassValue(3, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 3"; Rec."Size 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 3.';
                    CaptionClass = GetCaptionClassValue(3, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 3"; Rec."Difference 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 3.';
                    CaptionClass = GetCaptionClassValue(3, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize03Style_G;
                }
                field("Reference 4"; Rec."Reference 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 4.';
                    CaptionClass = GetCaptionClassValue(4, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 4"; Rec."Size 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 4.';
                    CaptionClass = GetCaptionClassValue(4, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 4"; Rec."Difference 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 4.';
                    CaptionClass = GetCaptionClassValue(4, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize04Style_G;
                }
                field("Reference 5"; Rec."Reference 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 5.';
                    CaptionClass = GetCaptionClassValue(5, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 5"; Rec."Size 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 5.';
                    CaptionClass = GetCaptionClassValue(5, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 5"; Rec."Difference 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 5.';
                    CaptionClass = GetCaptionClassValue(5, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize05Style_G;
                }
                field("Reference 6"; Rec."Reference 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 6.';
                    CaptionClass = GetCaptionClassValue(6, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 6"; Rec."Size 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 6.';
                    CaptionClass = GetCaptionClassValue(6, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 6"; Rec."Difference 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 6.';
                    CaptionClass = GetCaptionClassValue(6, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize06Style_G;
                }
                field("Reference 7"; Rec."Reference 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 7.';
                    CaptionClass = GetCaptionClassValue(7, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 7"; Rec."Size 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 7.';
                    CaptionClass = GetCaptionClassValue(7, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 7"; Rec."Difference 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 7.';
                    CaptionClass = GetCaptionClassValue(7, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize07Style_G;
                }
                field("Reference 8"; Rec."Reference 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 8.';
                    CaptionClass = GetCaptionClassValue(8, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 8"; Rec."Size 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 8.';
                    CaptionClass = GetCaptionClassValue(8, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 8"; Rec."Difference 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 8.';
                    CaptionClass = GetCaptionClassValue(8, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize08Style_G;
                }
                field("Reference 9"; Rec."Reference 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 9.';
                    CaptionClass = GetCaptionClassValue(9, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 9"; Rec."Size 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 9.';
                    CaptionClass = GetCaptionClassValue(9, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 9"; Rec."Difference 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 9.';
                    CaptionClass = GetCaptionClassValue(9, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize09Style_G;
                }
                field("Reference 10"; Rec."Reference 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 10.';
                    CaptionClass = GetCaptionClassValue(10, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 10"; Rec."Size 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 10.';
                    CaptionClass = GetCaptionClassValue(10, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 10"; Rec."Difference 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 10.';
                    CaptionClass = GetCaptionClassValue(10, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize10Style_G;
                }
                field("Reference 11"; Rec."Reference 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 11.';
                    CaptionClass = GetCaptionClassValue(11, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 11"; Rec."Size 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 11.';
                    CaptionClass = GetCaptionClassValue(11, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 11"; Rec."Difference 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 11.';
                    CaptionClass = GetCaptionClassValue(11, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize11Style_G;
                }
                field("Reference 12"; Rec."Reference 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 12.';
                    CaptionClass = GetCaptionClassValue(12, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 12"; Rec."Size 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 12.';
                    CaptionClass = GetCaptionClassValue(12, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 12"; Rec."Difference 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 12.';
                    CaptionClass = GetCaptionClassValue(12, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize12Style_G;
                }
                field("Reference 13"; Rec."Reference 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 13.';
                    CaptionClass = GetCaptionClassValue(13, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 13"; Rec."Size 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 13.';
                    CaptionClass = GetCaptionClassValue(13, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 13"; Rec."Difference 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 13.';
                    CaptionClass = GetCaptionClassValue(13, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize13Style_G;
                }
                field("Reference 14"; Rec."Reference 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 14.';
                    CaptionClass = GetCaptionClassValue(14, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 14"; Rec."Size 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 14.';
                    CaptionClass = GetCaptionClassValue(14, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 14"; Rec."Difference 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 14.';
                    CaptionClass = GetCaptionClassValue(14, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize14Style_G;
                }
                field("Reference 15"; Rec."Reference 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 15.';
                    CaptionClass = GetCaptionClassValue(15, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 15"; Rec."Size 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 15.';
                    CaptionClass = GetCaptionClassValue(15, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 15"; Rec."Difference 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 15.';
                    CaptionClass = GetCaptionClassValue(15, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize15Style_G;
                }
                field("Reference 16"; Rec."Reference 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 16.';
                    CaptionClass = GetCaptionClassValue(16, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 16"; Rec."Size 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 16.';
                    CaptionClass = GetCaptionClassValue(16, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 16"; Rec."Difference 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 16.';
                    CaptionClass = GetCaptionClassValue(16, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize16Style_G;
                }
                field("Reference 17"; Rec."Reference 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 17.';
                    CaptionClass = GetCaptionClassValue(17, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 17"; Rec."Size 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 17.';
                    CaptionClass = GetCaptionClassValue(17, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 17"; Rec."Difference 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 17.';
                    CaptionClass = GetCaptionClassValue(17, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize17Style_G;
                }
                field("Reference 18"; Rec."Reference 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 18.';
                    CaptionClass = GetCaptionClassValue(18, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 18"; Rec."Size 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 18.';
                    CaptionClass = GetCaptionClassValue(18, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 18"; Rec."Difference 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 18.';
                    CaptionClass = GetCaptionClassValue(18, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize18Style_G;
                }
                field("Reference 19"; Rec."Reference 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 19.';
                    CaptionClass = GetCaptionClassValue(19, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 19"; Rec."Size 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 19.';
                    CaptionClass = GetCaptionClassValue(19, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 19"; Rec."Difference 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 19.';
                    CaptionClass = GetCaptionClassValue(19, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize19Style_G;
                }
                field("Reference 20"; Rec."Reference 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference 20.';
                    CaptionClass = GetCaptionClassValue(20, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 20"; Rec."Size 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 20.';
                    CaptionClass = GetCaptionClassValue(20, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 20"; Rec."Difference 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 20.';
                    CaptionClass = GetCaptionClassValue(20, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize20Style_G;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        ShowSize(Rec);
        FieldEmphasis(Rec);  // beterna FD 25.07.17
    end;

    trigger OnOpenPage()
    begin
        ShowSize(Rec);
    end;

    var
        SizeCaption_G: array[20] of Code[10];
        DiffTxt: Label 'Diff.';
        RefTxt: Label 'Ref.';
        ShowRefTxt: Boolean;
        DiffSize01Style_G: Text;
        DiffSize02Style_G: Text;
        DiffSize03Style_G: Text;
        DiffSize04Style_G: Text;
        DiffSize05Style_G: Text;
        DiffSize06Style_G: Text;
        DiffSize07Style_G: Text;
        DiffSize08Style_G: Text;
        DiffSize09Style_G: Text;
        DiffSize10Style_G: Text;
        DiffSize11Style_G: Text;
        DiffSize12Style_G: Text;
        DiffSize13Style_G: Text;
        DiffSize14Style_G: Text;
        DiffSize15Style_G: Text;
        DiffSize16Style_G: Text;
        DiffSize17Style_G: Text;
        DiffSize18Style_G: Text;
        DiffSize19Style_G: Text;
        DiffSize20Style_G: Text;

    local procedure ShowSize(AdmeasProdRecordingLine_PT: Record "Admeas. Prod. Recording Line")
    var
        AdmeasProdRecordingLine_LT: Record "Admeas. Prod. Recording Line";
        RecRef_LRR: RecordRef;
        FieldNo_L: Integer;
        i: Integer;
    begin
        Clear(SizeCaption_G);

        AdmeasProdRecordingLine_LT.Reset();
        AdmeasProdRecordingLine_LT.SetRange("Admeas. Prod. Dev. Doc. No.", AdmeasProdRecordingLine_PT."Admeas. Prod. Dev. Doc. No.");
        AdmeasProdRecordingLine_LT.SetRange("Recording No.", AdmeasProdRecordingLine_PT."Recording No.");
        AdmeasProdRecordingLine_LT.SetRange("Line Type", AdmeasProdRecordingLine_LT."Line Type"::Size);
        if AdmeasProdRecordingLine_LT.FindFirst() then begin
            RecRef_LRR.GetTable(AdmeasProdRecordingLine_LT);
            i := 1;
            for FieldNo_L := AdmeasProdRecordingLine_LT.FieldNo("Size 1") to AdmeasProdRecordingLine_LT.FieldNo("Size 20") do begin
                SizeCaption_G[i] := Format(RecRef_LRR.Field(FieldNo_L));
                i += 1;
            end;
        end;
    end;

    local procedure GetCaptionClassValue(FieldNo_P: Integer; PreFix_P: Text): Text
    begin
        if (SizeCaption_G[FieldNo_P] = Format(FieldNo_P)) or (SizeCaption_G[FieldNo_P] = '') then
            exit(' ');

        if PreFix_P <> '' then
            exit(PreFix_P + ' ' + SizeCaption_G[FieldNo_P])
        else
            exit(SizeCaption_G[FieldNo_P]);
    end;

    [Scope('OnPrem')]
    procedure SetShowReferences(Set_P: Boolean)
    begin
        ShowRefTxt := Set_P;
        CurrPage.Update(false);
    end;

    local procedure FieldEmphasis(AdmeasProdRecordingLine_PT: Record "Admeas. Prod. Recording Line")
    begin
        // beterna FD 25.07.17
        Clear(DiffSize01Style_G);
        Clear(DiffSize02Style_G);
        Clear(DiffSize03Style_G);
        Clear(DiffSize04Style_G);
        Clear(DiffSize05Style_G);
        Clear(DiffSize06Style_G);
        Clear(DiffSize07Style_G);
        Clear(DiffSize08Style_G);
        Clear(DiffSize09Style_G);
        Clear(DiffSize10Style_G);
        Clear(DiffSize11Style_G);
        Clear(DiffSize12Style_G);
        Clear(DiffSize13Style_G);
        Clear(DiffSize14Style_G);
        Clear(DiffSize15Style_G);
        Clear(DiffSize16Style_G);
        Clear(DiffSize17Style_G);
        Clear(DiffSize18Style_G);
        Clear(DiffSize19Style_G);
        Clear(DiffSize20Style_G);

        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, '0', AdmeasProdRecordingLine_PT."Reference 1", AdmeasProdRecordingLine_PT."Reference 2", AdmeasProdRecordingLine_PT."Difference 1", DiffSize01Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 1", AdmeasProdRecordingLine_PT."Reference 2", AdmeasProdRecordingLine_PT."Reference 3", AdmeasProdRecordingLine_PT."Difference 2", DiffSize02Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 2", AdmeasProdRecordingLine_PT."Reference 3", AdmeasProdRecordingLine_PT."Reference 4", AdmeasProdRecordingLine_PT."Difference 3", DiffSize03Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 3", AdmeasProdRecordingLine_PT."Reference 4", AdmeasProdRecordingLine_PT."Reference 5", AdmeasProdRecordingLine_PT."Difference 4", DiffSize04Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 4", AdmeasProdRecordingLine_PT."Reference 5", AdmeasProdRecordingLine_PT."Reference 6", AdmeasProdRecordingLine_PT."Difference 5", DiffSize05Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 5", AdmeasProdRecordingLine_PT."Reference 6", AdmeasProdRecordingLine_PT."Reference 7", AdmeasProdRecordingLine_PT."Difference 6", DiffSize06Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 6", AdmeasProdRecordingLine_PT."Reference 7", AdmeasProdRecordingLine_PT."Reference 8", AdmeasProdRecordingLine_PT."Difference 7", DiffSize07Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 7", AdmeasProdRecordingLine_PT."Reference 8", AdmeasProdRecordingLine_PT."Reference 9", AdmeasProdRecordingLine_PT."Difference 8", DiffSize08Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 8", AdmeasProdRecordingLine_PT."Reference 9", AdmeasProdRecordingLine_PT."Reference 10", AdmeasProdRecordingLine_PT."Difference 9", DiffSize09Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 9", AdmeasProdRecordingLine_PT."Reference 10", AdmeasProdRecordingLine_PT."Reference 11", AdmeasProdRecordingLine_PT."Difference 10", DiffSize10Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 10", AdmeasProdRecordingLine_PT."Reference 11", AdmeasProdRecordingLine_PT."Reference 12", AdmeasProdRecordingLine_PT."Difference 11", DiffSize11Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 11", AdmeasProdRecordingLine_PT."Reference 12", AdmeasProdRecordingLine_PT."Reference 13", AdmeasProdRecordingLine_PT."Difference 12", DiffSize12Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 12", AdmeasProdRecordingLine_PT."Reference 13", AdmeasProdRecordingLine_PT."Reference 14", AdmeasProdRecordingLine_PT."Difference 13", DiffSize13Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 13", AdmeasProdRecordingLine_PT."Reference 14", AdmeasProdRecordingLine_PT."Reference 15", AdmeasProdRecordingLine_PT."Difference 14", DiffSize14Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 14", AdmeasProdRecordingLine_PT."Reference 15", AdmeasProdRecordingLine_PT."Reference 16", AdmeasProdRecordingLine_PT."Difference 15", DiffSize15Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 15", AdmeasProdRecordingLine_PT."Reference 16", AdmeasProdRecordingLine_PT."Reference 17", AdmeasProdRecordingLine_PT."Difference 16", DiffSize16Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 16", AdmeasProdRecordingLine_PT."Reference 17", AdmeasProdRecordingLine_PT."Reference 18", AdmeasProdRecordingLine_PT."Difference 17", DiffSize17Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 17", AdmeasProdRecordingLine_PT."Reference 18", AdmeasProdRecordingLine_PT."Reference 19", AdmeasProdRecordingLine_PT."Difference 18", DiffSize18Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 18", AdmeasProdRecordingLine_PT."Reference 19", AdmeasProdRecordingLine_PT."Reference 20", AdmeasProdRecordingLine_PT."Difference 19", DiffSize19Style_G);
        AdmeasProdRecordingLine_PT.CalcStyleEmphasis(AdmeasProdRecordingLine_PT, AdmeasProdRecordingLine_PT."Reference 19", AdmeasProdRecordingLine_PT."Reference 20", '0', AdmeasProdRecordingLine_PT."Difference 20", DiffSize20Style_G);

    end;
}

//#pragma implicitwith restore

