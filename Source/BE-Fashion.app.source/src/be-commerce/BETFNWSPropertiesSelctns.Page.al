/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407579 "BET FN WS Properties Selctns"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Webshop Properties Selections';

    layout
    {
        area(content)
        {
            field("Boolean_G[1]"; Boolean_G[1])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Webshop Categories.';
                Caption = 'Webshop Categories';
                Enabled = EnabledWebshopCategory_G;
            }
            field("Boolean_G[2]"; Boolean_G[2])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Dynamic Attributes.';
                Caption = 'Dynamic Attributes';
                Enabled = EnabledDynamicAttribute_G;
            }
            field("Boolean_G[3]"; Boolean_G[3])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Free Text Attributes.';
                Caption = 'Free Text Attributes';
                Enabled = EnabledFreetext_G;
            }
            field("Boolean_G[4]"; Boolean_G[4])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if cross selling is enabled.';
                Caption = 'Cross Selling';
                Enabled = EnabledCrossSelling_G;
            }
            field("Boolean_G[5]"; Boolean_G[5])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Meta Title.';
                Caption = 'Meta Title';
                Enabled = EnabledMetaTitle_G;
            }
            field("Boolean_G[6]"; Boolean_G[6])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Short Description.';
                Caption = 'Short Description';
                Enabled = EnabledShortDescription_G;
            }
            field("Boolean_G[7]"; Boolean_G[7])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Long Desciption.';
                Caption = 'Long Desciption';
                Enabled = EnabledLongDescription_G;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        Clear(WebshopMgt_LC);
        WebshopMgt_LC.SetEnabledProperties(SourceItem_G, Enabled_G);
        SetProberties();
    end;

    var
        SourceItem_G: Record Item;
        Boolean_G: array[15] of Boolean;
        Enabled_G: array[15] of Boolean;
        EnabledWebshopCategory_G: Boolean;
        EnabledFreetext_G: Boolean;
        EnabledDynamicAttribute_G: Boolean;
        EnabledCrossSelling_G: Boolean;
        EnabledMetaTitle_G: Boolean;
        EnabledShortDescription_G: Boolean;
        EnabledLongDescription_G: Boolean;

    [Scope('OnPrem')]
    procedure GetSelections(var Boolean_P: array[15] of Boolean)
    begin
        CopyArray(Boolean_P, Boolean_G, 1);
    end;

    [Scope('OnPrem')]
    procedure SetProberties()
    begin
        EnabledWebshopCategory_G := Enabled_G[1];
        EnabledDynamicAttribute_G := Enabled_G[2];
        EnabledFreetext_G := Enabled_G[3];
        EnabledCrossSelling_G := Enabled_G[4];
        EnabledMetaTitle_G := Enabled_G[5];
        EnabledShortDescription_G := Enabled_G[6];
        EnabledLongDescription_G := Enabled_G[7];
    end;

    [Scope('OnPrem')]
    procedure SetItem(ItemNo_P: Code[20])
    begin
        SourceItem_G.Get(ItemNo_P);
    end;

    [Scope('OnPrem')]
    procedure SetAllProperties()
    begin
        Enabled_G[1] := false; //geht bei Webshop Category nicht!
        Enabled_G[2] := true;
        Enabled_G[3] := true;
        Enabled_G[4] := true;
        Enabled_G[5] := true;
        Enabled_G[6] := true;
        Enabled_G[7] := true;
    end;
}

