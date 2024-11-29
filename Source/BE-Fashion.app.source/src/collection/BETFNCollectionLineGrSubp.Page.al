/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138728 "BET FN Collection Line Gr Subp"
{
    Caption = 'Inits';
    DelayedInsert = true;
    PageType = ListPart;
    PopulateAllFields = true;
    SourceTable = "BET FN Collection Line";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Source Typ"; Rec."Source Typ")
                {
                }
                field("Source Code"; Rec."Source Code")
                {
                }
                field("Source Description"; Rec."Source Description")
                {
                }
                field("Target Group"; Rec."Target Group")
                {
                }
                field("Price Level"; Rec."Price Level")
                {
                }
                field("Planed Quantity of Sales"; Rec."Planed Quantity of Sales")
                {
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                }
                field("Unit Price"; Rec."Unit Price")
                {
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                }
                field("Profit %"; Rec."Profit %")
                {
                }
                field("Planed Turnover"; Rec."Planed Turnover")
                {
                }
                field("Nos. Items planned"; Rec."Nos. Items planned")
                {
                }
                field("Nos. Colours per Item planned"; Rec."Nos. Colours per Item planned")
                {
                }
                field("Nos. Styles"; Rec."Nos. Styles")
                {
                }
                field("Nos Of Items"; NosOfItems_G)
                {
                    ToolTip = 'Specifies the number of Items.';
                    Caption = 'Nos. created Items';
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 0:0;
                    Editable = false;
                }
                field("Value"; Value_G)
                {
                    ToolTip = 'Specifies the Value.';
                    Caption = 'Status';
                    ExtendedDatatype = Ratio;
                }
                field(FDim1; Rec.FDim1)
                {
                    CaptionClass = DimCaption[1];
                    Visible = false;
                }
                field(FDim2; Rec.FDim2)
                {
                    CaptionClass = DimCaption[2];
                    Visible = false;
                }
                field(FDim3; Rec.FDim3)
                {
                    CaptionClass = DimCaption[3];
                    Visible = false;
                }
                field(FDim4; Rec.FDim4)
                {
                    CaptionClass = DimCaption[4];
                    Visible = false;
                }
                field(FDim5; Rec.FDim5)
                {
                    CaptionClass = DimCaption[5];
                    Visible = false;
                }
                field(FDim6; Rec.FDim6)
                {
                    CaptionClass = DimCaption[6];
                    Visible = false;
                }
                field(FDim7; Rec.FDim7)
                {
                    CaptionClass = DimCaption[7];
                    Visible = false;
                }
                field(FDim8; Rec.FDim8)
                {
                    CaptionClass = DimCaption[8];
                    Visible = false;
                }
                field(FDim9; Rec.FDim9)
                {
                    CaptionClass = DimCaption[9];
                    Visible = false;
                }
                field(FDim10; Rec.FDim10)
                {
                    CaptionClass = DimCaption[10];
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Create Item Options")
            {
                Caption = 'Create Item Options';
                ToolTip = 'Create Item Options.';
                Image = NewItem;

                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateItemOptionsQst: Label 'Create Item Options?';
                begin
                    if not ConfirmManagement.GetResponse(CreateItemOptionsQst, false) then
                        exit;
                    FormCreateItems();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcCreatedItems(Rec, NosOfItems_G, NosOfReleasedItems_G);
        if NosOfItems_G <> 0 then
            Value_G := NosOfReleasedItems_G / NosOfItems_G * 10000
        else
            Value_G := 0;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Clear(Value_G);
    end;

    var
        Value_G: Decimal;
        NosOfItems_G: Integer;
        NosOfReleasedItems_G: Integer;
        DimCaption: array[10] of Text[30];

    /// <summary>
    /// ShowDim.
    /// </summary>
    procedure ShowDim()
    var
        FashionSetup: Record "BET FN Fashion Setup";
        FashionDim_LT: Record Dimension;
    begin
        FashionSetup.Reset();
        FashionSetup.Get();

        if FashionSetup.FDim1 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim1);
            if FashionDim_LT.Name <> '' then
                DimCaption[1] := CopyStr('12,' + FashionDim_LT.Name + ',1', 1, MaxStrLen(DimCaption[1]))
            else
                DimCaption[1] := '12,' + FashionSetup.FDim1 + ',1'
        end else
            DimCaption[1] := '12,' + 'Dimension 1' + ',1';

        if FashionSetup.FDim2 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim2);
            if FashionDim_LT.Name <> '' then
                DimCaption[2] := CopyStr('12,' + FashionDim_LT.Name + ',1', 1, MaxStrLen(DimCaption[2]))
            else
                DimCaption[2] := '12,' + FashionSetup.FDim2 + ',1'
        end else
            DimCaption[2] := '12,' + 'Dimension 2' + ',1';

        if FashionSetup.FDim3 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim3);
            if FashionDim_LT.Name <> '' then
                DimCaption[3] := CopyStr('12,' + FashionDim_LT.Name + ',1', 1, MaxStrLen(DimCaption[3]))
            else
                DimCaption[3] := '12,' + FashionSetup.FDim3 + ',1'
        end else
            DimCaption[3] := '12,' + 'Dimension 3' + ',1';

        if FashionSetup.FDim4 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim4);
            if FashionDim_LT.Name <> '' then
                DimCaption[4] := CopyStr('12,' + FashionDim_LT.Name + ',1', 1, MaxStrLen(DimCaption[4]))
            else
                DimCaption[4] := '12,' + FashionSetup.FDim4 + ',1'
        end else
            DimCaption[4] := '12,' + 'Dimension 4' + ',1';

        if FashionSetup.FDim5 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim5);
            if FashionDim_LT.Name <> '' then
                DimCaption[5] := CopyStr('12,' + FashionDim_LT.Name + ',1', 1, MaxStrLen(DimCaption[5]))
            else
                DimCaption[5] := '12,' + FashionSetup.FDim5 + ',1'
        end else
            DimCaption[5] := '12,' + 'Dimension 5' + ',1';

        if FashionSetup.FDim6 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim6);
            if FashionDim_LT.Name <> '' then
                DimCaption[6] := CopyStr('12,' + FashionDim_LT.Name + ',1', 1, MaxStrLen(DimCaption[6]))
            else
                DimCaption[6] := '12,' + FashionSetup.FDim6 + ',1'
        end else
            DimCaption[6] := '12,' + 'Dimension 6' + ',1';

        if FashionSetup.FDim7 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim7);
            if FashionDim_LT.Name <> '' then
                DimCaption[7] := CopyStr('12,' + FashionDim_LT.Name + ',1', 1, MaxStrLen(DimCaption[7]))
            else
                DimCaption[7] := '12,' + FashionSetup.FDim7 + ',1'
        end else
            DimCaption[7] := '12,' + 'Dimension 7' + ',1';

        if FashionSetup.FDim8 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim8);
            if FashionDim_LT.Name <> '' then
                DimCaption[8] := CopyStr('12,' + FashionDim_LT.Name + ',1', 1, MaxStrLen(DimCaption[8]))
            else
                DimCaption[8] := '12,' + FashionSetup.FDim8 + ',1'
        end else
            DimCaption[8] := '12,' + 'Dimension 8' + ',1';

        if FashionSetup.FDim9 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim9);
            if FashionDim_LT.Name <> '' then
                DimCaption[9] := CopyStr('12,' + FashionDim_LT.Name + ',1', 1, MaxStrLen(DimCaption[9]))
            else
                DimCaption[9] := '12,' + FashionSetup.FDim9 + ',1'
        end else
            DimCaption[9] := '12,' + 'Dimension 9' + ',1';

        if FashionSetup.FDim10 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim10);
            if FashionDim_LT.Name <> '' then
                DimCaption[10] := CopyStr('12,' + FashionDim_LT.Name + ',1', 1, MaxStrLen(DimCaption[10]))
            else
                DimCaption[10] := '12,' + FashionSetup.FDim10 + ',1'
        end else
            DimCaption[10] := '12,' + 'Dimension 10' + ',1';
    end;

    /// <summary>
    /// FormCreateItems.
    /// </summary>
    procedure FormCreateItems()
    begin
        Rec.CreateItemDummies(Rec);
    end;
}

