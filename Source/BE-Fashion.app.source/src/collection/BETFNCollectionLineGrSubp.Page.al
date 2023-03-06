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

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Source Typ"; Rec."Source Typ")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Typ.';
                }
                field("Source Code"; Rec."Source Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Code.';
                }
                field("Source Description"; Rec."Source Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Description.';
                }
                field("Target Group"; Rec."Target Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Target Group.';
                }
                field("Price Level"; Rec."Price Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Level.';
                }
                field("Planed Quantity of Sales"; Rec."Planed Quantity of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planed Quantity of Sales.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price.';
                }
                field("Profit %"; Rec."Profit %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Profit %.';
                }
                field("Planed Turnover"; Rec."Planed Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planed Turnover.';
                }
                field("Nos. Items planned"; Rec."Nos. Items planned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Items planned.';
                }
                field("Nos. Colours per Item planned"; Rec."Nos. Colours per Item planned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Colours per Item planned.';
                }
                field("Nos. Styles"; Rec."Nos. Styles")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Styles.';
                }
                field("Nos Of Items"; NosOfItems_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Items.';
                    Caption = 'Nos. created Items';
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 0:0;
                    Editable = false;
                }
                field("Value"; Value_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value.';
                    Caption = 'Status';
                    ExtendedDatatype = Ratio;
                }
                field(FDim1; Rec.FDim1)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 1.';
                    CaptionClass = DimCaption[1];
                    Visible = false;
                }
                field(FDim2; Rec.FDim2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 2.';
                    CaptionClass = DimCaption[2];
                    Visible = false;
                }
                field(FDim3; Rec.FDim3)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 3.';
                    CaptionClass = DimCaption[3];
                    Visible = false;
                }
                field(FDim4; Rec.FDim4)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 4.';
                    CaptionClass = DimCaption[4];
                    Visible = false;
                }
                field(FDim5; Rec.FDim5)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 5.';
                    CaptionClass = DimCaption[5];
                    Visible = false;
                }
                field(FDim6; Rec.FDim6)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 6.';
                    CaptionClass = DimCaption[6];
                    Visible = false;
                }
                field(FDim7; Rec.FDim7)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 7.';
                    CaptionClass = DimCaption[7];
                    Visible = false;
                }
                field(FDim8; Rec.FDim8)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 8.';
                    CaptionClass = DimCaption[8];
                    Visible = false;
                }
                field(FDim9; Rec.FDim9)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 9.';
                    CaptionClass = DimCaption[9];
                    Visible = false;
                }
                field(FDim10; Rec.FDim10)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 10.';
                    CaptionClass = DimCaption[10];
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("<Action1140003>")
            {
                ApplicationArea = All;
                Caption = '&Create Item Options';
                Tooltip = 'Create Item Options';
                Image = NewItem;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Create Item Options';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                var
                    CreateItemOptionsQst: Label 'Create Item Options?';
                begin
                    if not Confirm(CreateItemOptionsQst) then
                        exit;
                    FormCreateItems();
                end;
            }
            action("Create Item Options")
            {
                ApplicationArea = All;
                Caption = 'Create Item Options';
                Tooltip = 'Create Item Options.';
                Image = NewItem;

                trigger OnAction()
                var
                    CreateItemOptionsQst: Label 'Create Item Options?';
                begin
                    if not Confirm(CreateItemOptionsQst) then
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
        DimCaption: array[10] of Text[30];
        NosOfItems_G: Integer;
        NosOfReleasedItems_G: Integer;
        Value_G: Decimal;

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
                DimCaption[1] := '12,' + FashionDim_LT.Name + ',1'
            else
                DimCaption[1] := '12,' + FashionSetup.FDim1 + ',1'
        end else
            DimCaption[1] := '12,' + 'Dimension 1' + ',1';

        if FashionSetup.FDim2 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim2);
            if FashionDim_LT.Name <> '' then
                DimCaption[2] := '12,' + FashionDim_LT.Name + ',1'
            else
                DimCaption[2] := '12,' + FashionSetup.FDim2 + ',1'
        end else
            DimCaption[2] := '12,' + 'Dimension 2' + ',1';

        if FashionSetup.FDim3 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim3);
            if FashionDim_LT.Name <> '' then
                DimCaption[3] := '12,' + FashionDim_LT.Name + ',1'
            else
                DimCaption[3] := '12,' + FashionSetup.FDim3 + ',1'
        end else
            DimCaption[3] := '12,' + 'Dimension 3' + ',1';

        if FashionSetup.FDim4 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim4);
            if FashionDim_LT.Name <> '' then
                DimCaption[4] := '12,' + FashionDim_LT.Name + ',1'
            else
                DimCaption[4] := '12,' + FashionSetup.FDim4 + ',1'
        end else
            DimCaption[4] := '12,' + 'Dimension 4' + ',1';

        if FashionSetup.FDim5 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim5);
            if FashionDim_LT.Name <> '' then
                DimCaption[5] := '12,' + FashionDim_LT.Name + ',1'
            else
                DimCaption[5] := '12,' + FashionSetup.FDim5 + ',1'
        end else
            DimCaption[5] := '12,' + 'Dimension 5' + ',1';

        if FashionSetup.FDim6 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim6);
            if FashionDim_LT.Name <> '' then
                DimCaption[6] := '12,' + FashionDim_LT.Name + ',1'
            else
                DimCaption[6] := '12,' + FashionSetup.FDim6 + ',1'
        end else
            DimCaption[6] := '12,' + 'Dimension 6' + ',1';

        if FashionSetup.FDim7 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim7);
            if FashionDim_LT.Name <> '' then
                DimCaption[7] := '12,' + FashionDim_LT.Name + ',1'
            else
                DimCaption[7] := '12,' + FashionSetup.FDim7 + ',1'
        end else
            DimCaption[7] := '12,' + 'Dimension 7' + ',1';

        if FashionSetup.FDim8 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim8);
            if FashionDim_LT.Name <> '' then
                DimCaption[8] := '12,' + FashionDim_LT.Name + ',1'
            else
                DimCaption[8] := '12,' + FashionSetup.FDim8 + ',1'
        end else
            DimCaption[8] := '12,' + 'Dimension 8' + ',1';

        if FashionSetup.FDim9 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim9);
            if FashionDim_LT.Name <> '' then
                DimCaption[9] := '12,' + FashionDim_LT.Name + ',1'
            else
                DimCaption[9] := '12,' + FashionSetup.FDim9 + ',1'
        end else
            DimCaption[9] := '12,' + 'Dimension 9' + ',1';

        if FashionSetup.FDim10 <> '' then begin
            FashionDim_LT.Get(FashionSetup.FDim10);
            if FashionDim_LT.Name <> '' then
                DimCaption[10] := '12,' + FashionDim_LT.Name + ',1'
            else
                DimCaption[10] := '12,' + FashionSetup.FDim10 + ',1'
        end else
            DimCaption[10] := '12,' + 'Dimension 10' + ',1';
    end;

    procedure FormCreateItems()
    begin
        Rec.CreateItemDummies(Rec);
    end;
}

