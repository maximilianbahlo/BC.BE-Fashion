/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079209 "BET FN Sizes Assigned Subpage"
{
    Caption = 'Sizes Assigned';
    PageType = ListPart;
    SourceTable = "BET FN Sizes Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                    BlankZero = true;
                }
                field("Print Size"; Rec."Print Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Print Size.';
                    Visible = false;
                }
                field(Descrip; Descrip_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description';
                    Caption = 'Description';
                    Editable = false;
                }
                field("Statistic Size Run"; Rec."Statistic Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Size Run.';
                    Visible = false;
                }
                field("Statistic Size"; Rec."Statistic Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Size.';
                    Visible = false;
                }
                field("Country Size 1"; SizeTranslationArray_G[1])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Size 1.';
                    CaptionClass = CountryArray_G[1];
                    Visible = FieldCaptionVisible1_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.SetCountrySizeTranslation(Rec, CountryArray_G[1], SizeTranslationArray_G[1]);
                    end;
                }
                field("Country Size 2"; SizeTranslationArray_G[2])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Size 2.';
                    CaptionClass = CountryArray_G[2];
                    Visible = FieldCaptionVisible2_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.SetCountrySizeTranslation(Rec, CountryArray_G[2], SizeTranslationArray_G[2]);
                    end;
                }
                field("Country Size 3"; SizeTranslationArray_G[3])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Size 3.';
                    CaptionClass = CountryArray_G[3];
                    Visible = FieldCaptionVisible3_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.SetCountrySizeTranslation(Rec, CountryArray_G[3], SizeTranslationArray_G[3]);
                    end;
                }
                field("Country Size 4"; SizeTranslationArray_G[4])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Size 4.';
                    CaptionClass = CountryArray_G[4];
                    Visible = FieldCaptionVisible4_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.SetCountrySizeTranslation(Rec, CountryArray_G[4], SizeTranslationArray_G[4]);
                    end;
                }
                field("Country Size 5"; SizeTranslationArray_G[5])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Size 5.';
                    CaptionClass = CountryArray_G[5];
                    Visible = FieldCaptionVisible5_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.SetCountrySizeTranslation(Rec, CountryArray_G[5], SizeTranslationArray_G[5]);
                    end;
                }
                field("Country Size 6"; SizeTranslationArray_G[6])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Size 6.';
                    CaptionClass = CountryArray_G[6];
                    Visible = FieldCaptionVisible6_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.SetCountrySizeTranslation(Rec, CountryArray_G[6], SizeTranslationArray_G[6]);
                    end;
                }
                field("Country Size 7"; SizeTranslationArray_G[7])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Size 7.';
                    CaptionClass = CountryArray_G[7];
                    Visible = FieldCaptionVisible7_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.SetCountrySizeTranslation(Rec, CountryArray_G[7], SizeTranslationArray_G[7]);
                    end;
                }
                field("Country Size 8"; SizeTranslationArray_G[8])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Size 8.';
                    CaptionClass = CountryArray_G[8];
                    Visible = FieldCaptionVisible8_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.SetCountrySizeTranslation(Rec, CountryArray_G[8], SizeTranslationArray_G[8]);
                    end;
                }
                field("Country Size 9"; SizeTranslationArray_G[9])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Size 9.';
                    CaptionClass = CountryArray_G[9];
                    Visible = FieldCaptionVisible9_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.SetCountrySizeTranslation(Rec, CountryArray_G[9], SizeTranslationArray_G[9]);
                    end;
                }
                field("Country Size 10"; SizeTranslationArray_G[10])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Size 10.';
                    CaptionClass = CountryArray_G[10];
                    Visible = FieldCaptionVisible10_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.SetCountrySizeTranslation(Rec, CountryArray_G[10], SizeTranslationArray_G[10]);
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        SizeTxt: Label 'Size';
    begin
        Descrip_G := '';
        if Rec.Size <> '' then
            if SizeRunsTotal_GT.Get(Rec."Size Run") then
                Descrip_G := SizeRunsTotal_GT.Description + ' ' + SizeTxt + ' ' + Rec.Size;

        MatrixMgt_LC.GetCountrySizeTranslations(Rec, CountryArray_G, SizeTranslationArray_G);//FN ROP 25.06.18

        SetVisibility();//FN ROP 25.06.18
    end;

    trigger OnOpenPage()
    begin
        //Ermittlung der Länder, welche Landesspez. Größen haben
        MatrixMgt_GC.GetCountriesForSizeTranslation(Rec."Size Run", CountryArray_G);//FN ROP 25.06.18
    end;

    var
        SizeRunsTotal_GT: Record "BET FN Size Runs Total";
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        Descrip_G: Text[250];
        SizeTranslationArray_G: array[10] of Code[10];
        CountryArray_G: array[10] of Code[10];
        FieldCaptionVisible1_G: Boolean;
        FieldCaptionVisible2_G: Boolean;
        FieldCaptionVisible3_G: Boolean;
        FieldCaptionVisible4_G: Boolean;
        FieldCaptionVisible5_G: Boolean;
        FieldCaptionVisible6_G: Boolean;
        FieldCaptionVisible7_G: Boolean;
        FieldCaptionVisible8_G: Boolean;
        FieldCaptionVisible9_G: Boolean;
        FieldCaptionVisible10_G: Boolean;

    local procedure RefreshVisibility()
    begin
        ReSetVisibility();
        SetVisibility();
    end;

    local procedure ResetVisibility()
    begin
        FieldCaptionVisible1_G := false;
        FieldCaptionVisible2_G := false;
        FieldCaptionVisible3_G := false;
        FieldCaptionVisible4_G := false;
        FieldCaptionVisible5_G := false;
        FieldCaptionVisible6_G := false;
        FieldCaptionVisible7_G := false;
        FieldCaptionVisible8_G := false;
        FieldCaptionVisible9_G := false;
        FieldCaptionVisible10_G := false;
    end;

    local procedure SetVisibility()
    begin
        if CountryArray_G[1] <> '' then
            FieldCaptionVisible1_G := true;
        if CountryArray_G[2] <> '' then
            FieldCaptionVisible2_G := true;
        if CountryArray_G[3] <> '' then
            FieldCaptionVisible3_G := true;
        if CountryArray_G[4] <> '' then
            FieldCaptionVisible4_G := true;
        if CountryArray_G[5] <> '' then
            FieldCaptionVisible5_G := true;
        if CountryArray_G[6] <> '' then
            FieldCaptionVisible6_G := true;
        if CountryArray_G[7] <> '' then
            FieldCaptionVisible7_G := true;
        if CountryArray_G[8] <> '' then
            FieldCaptionVisible8_G := true;
        if CountryArray_G[9] <> '' then
            FieldCaptionVisible9_G := true;
        if CountryArray_G[10] <> '' then
            FieldCaptionVisible10_G := true;
    end;
}

