page 50226 "EcoParticipation ItemLink List"
{
    Caption = 'Eco-participation item links', Comment = 'FRA="Liens articles éco-participation"';
    PageType = List;
    SourceTable = "EcoParticipation Item Link";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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

    actions
    {
        area(processing)
        {
            action(ViewCard)
            {
                Caption = 'Edit Link', Comment = 'FRA="Modifier lien"';
                ApplicationArea = All;
                Image = EditLines;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "EcoParticipation ItemLink Card";
                RunPageMode = Edit;
            }
        }
    }
}
