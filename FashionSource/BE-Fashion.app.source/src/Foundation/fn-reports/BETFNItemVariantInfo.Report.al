/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079362 "BET FN Item Variant Info"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ItemVariantInformation.rdlc';
    Caption = 'Item Overview';
    Extensible = true;
    Permissions = tabledata "Company Information" = r,
                    tabledata Item = r,
                    tabledata "Item Variant" = r;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.";
            column(USERID; UserId())
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(Company_Name; Company.Name)
            {
            }
            column(Item_Variant_CodeCaption; "Item Variant".FieldCaption(Code))
            {
            }
            column(Item_Variant__Item_No__Caption; "Item Variant".FieldCaption("Item No."))
            {
            }
            column(Item_Variant__Size_Run_Caption; "Item Variant".FieldCaption("BET FN Size Run"))
            {
            }
            column(Item_Variant_SizeCaption; "Item Variant".FieldCaption("BET FN Size"))
            {
            }
            column(Item_Variant_ColourCaption; "Item Variant".FieldCaption("BET FN Colour"))
            {
            }
            column(Item_Variant_InventoryCaption; "Item Variant".FieldCaption("BET FN Inventory"))
            {
            }
            column(Item_Variant_InformationsCaption; Item_Variant_InformationsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(DescriptionCaption; DescriptionCaptionLbl)
            {
            }
            column(Item_No_; "No.")
            {
            }
            dataitem("Item Variant"; "Item Variant")
            {
                DataItemLink = "Item No." = field("No.");
                DataItemTableView = sorting("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                RequestFilterFields = "BET FN Size Run", "BET FN Colour";
                column(Item_Variant_Code; Code)
                {
                }
                column(Item_Variant__Size_Run_; "BET FN Size Run")
                {
                }
                column(Item_Variant_Size; "BET FN Size")
                {
                }
                column(Item_Variant__Item_No__; "Item No.")
                {
                }
                column(Item_Variant_Colour; "BET FN Colour")
                {
                }
                column(Item_Variant_Inventory; "BET FN Inventory")
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DescriptionText; DescriptionText)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    DescriptionText := CopyStr(Item.Description, 1, MaxStrLen(DescriptionText));
                end;
            }

            trigger OnPreDataItem()
            begin
                Company.Get();
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Company: Record "Company Information";
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        DescriptionCaptionLbl: Label 'Description';
        Item_Variant_InformationsCaptionLbl: Label 'Item Variant Informations';
        DescriptionText: Text[50];
}

