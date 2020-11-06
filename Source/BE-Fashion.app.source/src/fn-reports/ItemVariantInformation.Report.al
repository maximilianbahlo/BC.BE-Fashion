/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079362 "Item Variant Information"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ItemVariantInformation.rdlc';
    Caption = 'Item Variant Information';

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
            column(Item_Variant__Size_Run_Caption; "Item Variant".FieldCaption("Size Run"))
            {
            }
            column(Item_Variant_SizeCaption; "Item Variant".FieldCaption(Size))
            {
            }
            column(Item_Variant_ColourCaption; "Item Variant".FieldCaption(Colour))
            {
            }
            column(Item_Variant_InventoryCaption; "Item Variant".FieldCaption(Inventory))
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
                DataItemLink = "Item No." = FIELD("No.");
                DataItemTableView = SORTING("Item No.", Colour, "Size Run", "Sequence Size");
                RequestFilterFields = "Size Run", Colour;
                column(Item_Variant_Code; Code)
                {
                }
                column(Item_Variant__Size_Run_; "Size Run")
                {
                }
                column(Item_Variant_Size; Size)
                {
                }
                column(Item_Variant__Item_No__; "Item No.")
                {
                }
                column(Item_Variant_Colour; Colour)
                {
                }
                column(Item_Variant_Inventory; Inventory)
                {
                    DecimalPlaces = 0 : 0;
                }
                column(DescriptionText; DescriptionText)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    DescriptionText := Item.Description;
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
        DescriptionText: Text[50];
        Item_Variant_InformationsCaptionLbl: Label 'Item Variant Informations';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        DescriptionCaptionLbl: Label 'Description';
}

