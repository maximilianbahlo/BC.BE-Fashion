/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138729 "BET FN Collection Ln Item Subp"
{
    Caption = 'Prototypes';
    PageType = ListPart;
    SourceTable = Item;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Dimension" = r,
                      tabledata "Item" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Division; Rec."BET FN Division")
                {
                    Visible = false;
                }
                field("Main Waregroup"; Rec."BET FN Main Waregroup")
                {
                    Visible = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Model Status"; Rec."BET FN Model Status")
                {
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    Style = Strong;
                    StyleExpr = "No.Emphasize";

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PageManagement: Codeunit "Page Management";
                    begin
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(Rec));
                    end;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Season; Rec."BET FN Season")
                {
                }
                field("Target Group"; Rec."BET FN Target Group")
                {
                    Editable = false;
                }
                field("Price Level"; Rec."BET FN Price Level")
                {
                    Editable = false;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("&Model Card")
            {
                Caption = 'Model Card';
                ToolTip = 'Model Card';
                Image = ViewPage;

                trigger OnAction()
                begin
                    ShowModelForm();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        NoOnFormat();
    end;

    var
        "No.Attention": Boolean;
        "No.Emphasize": Boolean;
        [Obsolete('Not Used and moved to BET FN Fashion Dimension Mgt.', '25.2')]
        DimCaption: array[10] of Text[30];

    /// <summary>
    /// ShowDim.
    /// </summary>
    [Obsolete('Not Used and moved to BET FN Fashion Dimension Mgt.', '25.2')]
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
    /// ShowModelForm.
    /// </summary>
    procedure ShowModelForm()
    var
        Item_LT: Record Item;
    begin
        Item_LT.Reset();
        Item_LT.SetCurrentKey(Item_LT."BET FN Collection");
        Item_LT.SetRange(Item_LT."BET FN Collection", Rec."BET FN Collection");
        Item_LT := Rec;
        if Item_LT.Find() then
            Page.RunModal(Page::"BET FN Model Card", Item_LT);
    end;

    local procedure NoOnFormat()
    begin
        case Rec."BET FN Model Status" of
            Rec."BET FN Model Status"::Sale:
                begin
                    "No.Emphasize" := false;
                    "No.Attention" := false;
                end;
            Rec."BET FN Model Status"::Preparation:
                begin
                    "No.Emphasize" := true;
                    "No.Attention" := true;
                end;
            Rec."BET FN Model Status"::Production:
                "No.Emphasize" := true;
        end;
    end;
}

