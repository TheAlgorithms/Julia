using TheAlgorithms.ProjectRosalind

@testset "Project Rosalind" begin
    @testset "Project Rosalind: Count Nucleotides" begin
        @test count_nucleotides(
            "AGCTTTTCATTCTGACTGCAACGGGCAATATGTCTCTGTGTGGATTAAAAAAAGAGTGTCTGATAGCAGC",
        ) == "20 12 17 21"
        @test count_nucleotides("") == "0 0 0 0"
    end

    @testset "Project Rosalind: DNA to RNA" begin
        @test dna2rna("GATGGAACTTGACTACGTAAATT") == "GAUGGAACUUGACUACGUAAAUU"
        @test dna2rna("") == ""
    end

    @testset "Project Rosalind: Reverse Complement" begin
        @test reverse_complement("AAAACCCGGT") == "ACCGGGTTTT"
        @test reverse_complement("") == ""
        @test_throws ArgumentError reverse_complement("AXTG")
    end

    @testset "Project Rosalind: Rabbits" begin
        @test rabbits(5, 3) == 19
        @test rabbits(15, 2) == 10923
        @test rabbits(10, 3) == 1159
        @test rabbits(0, 3) == 0
        @test rabbits(1, 5) == 1
        @test_throws DomainError rabbits(-1, 3)
        @test_throws DomainError rabbits(5, -1)
    end
end
