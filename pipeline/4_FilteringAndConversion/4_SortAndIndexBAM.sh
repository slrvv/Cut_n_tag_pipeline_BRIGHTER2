################################################################################
#                                                                              #
# cut & tag pipeline R-loop project                                            #
#                                                                              #
# 4. Reproducibility assessment                                                #
# wetlab: Serkan Meydaner & Celeste Franconi                                   #
# purpose: create deeptools heatmap for reproducibility assessment             #
################################################################################

projPath=$1
experimentSummary=$2


#-------------------------Script-----------------------------------------------#

echo "sort bam files"
while IFS=, read -r SampleName R1 R2
do
  samtools sort $projPath/alignment/bam/$SampleName.mapped.bam -o $projPath/alignment/bam/$SampleName.mapped.bam.sorted
  samtools sort $projPath/alignment/bam/$SampleName.mapped.rmDup.bam -o $projPath/alignment/bam/$SampleName.mapped.rmDup.bam.sorted
done < <(tail -n +2 $experimentSummary )

echo "index bam files"
while IFS=, read -r SampleName R1 R2
do
  samtools index $projPath/alignment/bam/$SampleName.mapped.bam.sorted $projPath/alignment/bam/$SampleName.mapped.bam.sorted.bai
  samtools index $projPath/alignment/bam/$SampleName.mapped.rmDup.bam.sorted $projPath/alignment/bam/$SampleName.mapped.rmDup.bam.sorted.bai
done < <(tail -n +2 $experimentSummary )
