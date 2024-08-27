/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079420 "BET FN Fashion Items By Vendor"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Fashion Items by Vendor';
    CardPageId = "Item Card";
    DataCaptionFields = "Vendor No.", "No.";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = Item;
    SourceTableView = sorting("Vendor Item No.", "Vendor No.")
                      order(ascending);

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    Editable = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Purchase Type"; Rec."BET FN Purchase Type")
                {
                    ToolTip = 'Specifies the Purchase Type.';
                }
                field(Season; Rec."BET FN Season")
                {
                    ToolTip = 'Specifies the Season.';
                }
                field("Ident Numbers Type"; Rec."BET FN Identification Nos Type")
                {
                    ToolTip = 'Specifies the Ident Numbers Type.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field(FDim1; Rec."BET FN FDim1")
                {
                    ToolTip = 'Specifies the Fashion Dimension 1.';
                    CaptionClass = DimCaption_G[1];
                }
                field(FDim2; Rec."BET FN FDim2")
                {
                    ToolTip = 'Specifies the Fashion Dimension 2.';
                    CaptionClass = DimCaption_G[2];
                }
                field(Inventory; Rec.Inventory)
                {
                    ToolTip = 'Specifies the Inventory.';
                    Editable = false;
                }
                field("Qty. on Sales Order"; Rec."Qty. on Sales Order")
                {
                    ToolTip = 'Specifies the Quantity in Sales Orders.';
                    Editable = false;
                }
                field("Qty. on Purch. Order"; Rec."Qty. on Purch. Order")
                {
                    ToolTip = 'Specifies the Quantity in Purchase Orders.';
                    Editable = false;
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ToolTip = 'Specifies the Unit Cost.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Sales (Qty.)"; Rec."Sales (Qty.)")
                {
                    ToolTip = 'Specifies the quantity of sales.';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        FashionShowDim();
    end;

    var
        DimCaption_G: array[10] of Text[30];

    /// <summary>
    /// FashionShowDim.
    /// </summary>
    procedure FashionShowDim()
    var
        Dim_LT: Record "BET FN Fashion Dimensions";
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Reset();
        FashionSetup_LT.Get();
        if FashionSetup_LT.FDim1 <> '' then begin
            Dim_LT.Get(FashionSetup_LT.FDim1);
            if Dim_LT.Name <> '' then
                DimCaption_G[1] := CopyStr('12,' + Dim_LT.Name + ',1', 1, MaxStrLen(DimCaption_G[1]))
            else
                DimCaption_G[1] := '12,' + FashionSetup_LT.FDim1 + ',1'
        end else
            DimCaption_G[1] := '12,' + 'Dimension 1' + ',1';

        if FashionSetup_LT.FDim2 <> '' then begin
            Dim_LT.Get(FashionSetup_LT.FDim2);
            if Dim_LT.Name <> '' then
                DimCaption_G[2] := CopyStr('12,' + Dim_LT.Name + ',1', 1, MaxStrLen(DimCaption_G[2]))
            else
                DimCaption_G[2] := '12,' + FashionSetup_LT.FDim2 + ',1'
        end else
            DimCaption_G[2] := '12,' + 'Dimension 2' + ',1';

        if FashionSetup_LT.FDim3 <> '' then begin
            Dim_LT.Get(FashionSetup_LT.FDim3);
            if Dim_LT.Name <> '' then
                DimCaption_G[3] := CopyStr('12,' + Dim_LT.Name + ',1', 1, MaxStrLen(DimCaption_G[3]))
            else
                DimCaption_G[3] := '12,' + FashionSetup_LT.FDim3 + ',1'
        end else
            DimCaption_G[3] := '12,' + 'Dimension 3' + ',1';

        if FashionSetup_LT.FDim4 <> '' then begin
            Dim_LT.Get(FashionSetup_LT.FDim4);
            if Dim_LT.Name <> '' then
                DimCaption_G[4] := CopyStr('12,' + Dim_LT.Name + ',1', 1, MaxStrLen(DimCaption_G[4]))
            else
                DimCaption_G[4] := '12,' + FashionSetup_LT.FDim4 + ',1'
        end else
            DimCaption_G[4] := '12,' + 'Dimension 4' + ',1';

        if FashionSetup_LT.FDim5 <> '' then begin
            Dim_LT.Get(FashionSetup_LT.FDim5);
            if Dim_LT.Name <> '' then
                DimCaption_G[5] := CopyStr('12,' + Dim_LT.Name + ',1', 1, MaxStrLen(DimCaption_G[5]))
            else
                DimCaption_G[5] := '12,' + FashionSetup_LT.FDim5 + ',1'
        end else
            DimCaption_G[5] := '12,' + 'Dimension 5' + ',1';

        if FashionSetup_LT.FDim6 <> '' then begin
            Dim_LT.Get(FashionSetup_LT.FDim6);
            if Dim_LT.Name <> '' then
                DimCaption_G[6] := CopyStr('12,' + Dim_LT.Name + ',1', 1, MaxStrLen(DimCaption_G[6]))
            else
                DimCaption_G[6] := '12,' + FashionSetup_LT.FDim6 + ',1'
        end else
            DimCaption_G[6] := '12,' + 'Dimension 6' + ',1';

        if FashionSetup_LT.FDim7 <> '' then begin
            Dim_LT.Get(FashionSetup_LT.FDim7);
            if Dim_LT.Name <> '' then
                DimCaption_G[7] := CopyStr('12,' + Dim_LT.Name + ',1', 1, MaxStrLen(DimCaption_G[7]))
            else
                DimCaption_G[7] := '12,' + FashionSetup_LT.FDim7 + ',1'
        end else
            DimCaption_G[7] := '12,' + 'Dimension 7' + ',1';

        if FashionSetup_LT.FDim8 <> '' then begin
            Dim_LT.Get(FashionSetup_LT.FDim8);
            if Dim_LT.Name <> '' then
                DimCaption_G[8] := CopyStr('12,' + Dim_LT.Name + ',1', 1, MaxStrLen(DimCaption_G[8]))
            else
                DimCaption_G[8] := '12,' + FashionSetup_LT.FDim8 + ',1'
        end else
            DimCaption_G[8] := '12,' + 'Dimension 8' + ',1';

        if FashionSetup_LT.FDim9 <> '' then begin
            Dim_LT.Get(FashionSetup_LT.FDim9);
            if Dim_LT.Name <> '' then
                DimCaption_G[9] := CopyStr('12,' + Dim_LT.Name + ',1', 1, MaxStrLen(DimCaption_G[9]))
            else
                DimCaption_G[9] := '12,' + FashionSetup_LT.FDim9 + ',1'
        end else
            DimCaption_G[9] := '12,' + 'Dimension 9' + ',1';

        if FashionSetup_LT.FDim10 <> '' then begin
            Dim_LT.Get(FashionSetup_LT.FDim10);
            if Dim_LT.Name <> '' then
                DimCaption_G[10] := CopyStr('12,' + Dim_LT.Name + ',1', 1, MaxStrLen(DimCaption_G[10]))
            else
                DimCaption_G[10] := '12,' + FashionSetup_LT.FDim10 + ',1'
        end else
            DimCaption_G[10] := '12,' + 'Dimension 10' + ',1';
    end;
}

