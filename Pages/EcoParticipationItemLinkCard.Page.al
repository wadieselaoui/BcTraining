page 50229 "EcoParticipation ItemLink Card"
{
    Caption = 'Eco-participation item link', Comment = 'FRA="Lien article éco-participation"';
    PageType = Card;
    SourceTable = "EcoParticipation Item Link";
    ApplicationArea = All;
    UsageCategory = Tasks;
    Editable = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General', Comment = 'FRA="Général"';
                field("EcoParticipation Type"; Rec."EcoParticipation Type")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("EcoParticipation Code"; Rec."EcoParticipation Code")
                {
                    ApplicationArea = All;
                }
                field("Unit Coefficient"; Rec."Unit Coefficient")
                {
                    ApplicationArea = All;
                }
                field("Product Posting Group Code"; Rec."Product Posting Group Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
