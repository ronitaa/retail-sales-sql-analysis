"""Create the portfolio dashboard from the verified SQL exports."""
import csv
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter, PercentFormatter

ROOT=Path(__file__).resolve().parents[1]
RESULTS=ROOT/'advanced/results'
def read(name):
    with (RESULTS/name).open(newline='') as f: return list(csv.DictReader(f))
monthly=read('01_monthly_trends.csv')
products=read('04_product_profitability.csv')
discount=read('05_discount_margin.csv')
customers=read('06_customer_concentration.csv')
revenue=sum(float(r['revenue']) for r in monthly)
profit=sum(float(r['profit']) for r in monthly)
orders=sum(int(r['orders']) for r in monthly)
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'text.color':'#24374A','axes.labelcolor':'#536879','xtick.color':'#536879','ytick.color':'#536879','axes.titleweight':'bold','axes.titlesize':15})
fig,axs=plt.subplots(2,2,figsize=(14,10.5),facecolor='#F2F5F7')
fig.subplots_adjust(left=.09,right=.95,top=.73,bottom=.10,hspace=.54,wspace=.30)
fig.text(.06,.95,'Retail performance & customer insights',fontsize=26,weight='bold')
fig.text(.06,.91,'2025  |  SQLite analysis  |  Synthetic retail dataset',fontsize=12,color='#536879')
for x,label,value in zip([.06,.30,.55,.78],['ORDERS','NET REVENUE','GROSS PROFIT','GROSS MARGIN'],[f'{orders:,}',f'${revenue:,.0f}',f'${profit:,.0f}',f'{profit/revenue:.2%}']):
    fig.text(x,.858,label,fontsize=10,color='#536879',weight='bold')
    fig.text(x,.814,value,fontsize=25,weight='bold',color='#123B50')
for ax in axs.flat:
    ax.set_facecolor('#F2F5F7'); ax.spines[['top','right','left']].set_visible(False)
    ax.spines['bottom'].set_color('#CBD5DD'); ax.grid(axis='y',alpha=.4,color='#CBD5DD')
    ax.set_axisbelow(True); ax.tick_params(length=0)
money=FuncFormatter(lambda x,pos:f'${x/1000:g}k')
ax=axs[0,0]
months=['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec']
ax.plot(months,[float(r['revenue']) for r in monthly],'-o',color='#087E8B',label='Revenue',linewidth=2.6,markersize=4)
ax.plot(months,[float(r['trailing_3_month_avg']) for r in monthly],'--',color='#A66B27',label='Trailing 3-month average',linewidth=2)
ax.set_title('Monthly revenue',loc='left',pad=13); ax.yaxis.set_major_formatter(money)
ax.set_ylim(0,16000); ax.tick_params(axis='x',labelsize=9)
ax.legend(frameon=False,loc='lower right',fontsize=9)
ax=axs[0,1]
p=products[::-1]
ax.barh([r['name'] for r in p],[float(r['profit']) for r in p],color=['#92AFB4']*4+['#087E8B']*2,height=.58)
ax.set_title('Gross profit by product',loc='left',pad=13); ax.xaxis.set_major_formatter(money); ax.set_xlim(0,14500); ax.grid(axis='y',visible=False); ax.grid(axis='x',alpha=.3)
for i,r in enumerate(p): ax.text(float(r['profit'])+180,i,f'${float(r["profit"])/1000:.1f}k',va='center',fontsize=9)
ax=axs[1,0]
for category,color in [('Electronics','#087E8B'),('Home','#A66B27'),('Office','#45659B')]:
    rows=[r for r in discount if r['category']==category]
    ax.plot([int(r['discount_pct']) for r in rows],[float(r['margin_pct']) for r in rows],'-o',label=category,color=color,linewidth=2.5)
ax.set_title('Gross margin by discount',loc='left',pad=13); ax.set_xticks([0,10,20],['0%','10%','20%']); ax.yaxis.set_major_formatter(PercentFormatter(100)); ax.set_ylim(0,70); ax.legend(frameon=False,fontsize=9)
ax=axs[1,1]
ax.plot([0]+[int(r['customer_rank']) for r in customers],[0]+[float(r['cumulative_share_pct']) for r in customers],linewidth=2.7,color='#087E8B')
ax.plot([0,100],[0,100],'--',linewidth=1.2,color='#9BABB5',label='Equal spending reference')
ax.scatter([20],[float(customers[19]['cumulative_share_pct'])],color='#A66B27',zorder=3)
ax.annotate('Top 20 customers: 35% of revenue',(20,35),xytext=(26,15),arrowprops={'arrowstyle':'-','color':'#A66B27'},fontsize=9)
ax.set_title('Customer revenue concentration',loc='left',pad=13); ax.set_xlabel('Customers ranked by revenue'); ax.yaxis.set_major_formatter(PercentFormatter(100)); ax.set_xlim(0,100); ax.set_ylim(0,105); ax.legend(frameon=False,fontsize=9,loc='upper left')
fig.text(.06,.035,'Gross profit = net sales − product cost. Discount comparisons are descriptive, not causal. Data are fictional.',fontsize=10,color='#536879')
out=ROOT/'advanced/charts/dashboard.png'; out.parent.mkdir(exist_ok=True); fig.savefig(out,dpi=150,facecolor=fig.get_facecolor()); plt.close(fig)
print(f'Generated {out.name}')
