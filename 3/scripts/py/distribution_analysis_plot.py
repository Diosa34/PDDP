import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv('segment_distribution.csv')

df = df.sort_values('gp_segment_id')

plt.figure(figsize=(8, 5))
bars = plt.bar(df['gp_segment_id'].astype(str), df['percent'])

plt.xlabel('Segment ID')
plt.ylabel('Percentage of rows (%)')
plt.title('Data Distribution Across Segments (sales_pipeline)')

# подписи над столбцами
for bar, pct in zip(bars, df['percent']):
    plt.text(bar.get_x() + bar.get_width()/2, bar.get_height(),
             f'{pct:.1f}%', ha='center', va='bottom')

plt.tight_layout()

plt.savefig('distribution.png')
plt.show()
