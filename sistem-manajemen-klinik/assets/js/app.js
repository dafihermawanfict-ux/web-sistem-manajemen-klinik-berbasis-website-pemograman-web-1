document.addEventListener('DOMContentLoaded',()=>{
 const toggle=document.getElementById('menuToggle'),side=document.getElementById('sidebar');
 if(toggle&&side)toggle.addEventListener('click',()=>side.classList.toggle('open'));
 const search=document.getElementById('tableSearch');
 if(search)search.addEventListener('input',()=>{const q=search.value.toLowerCase();document.querySelectorAll('.data-table tbody tr').forEach(tr=>tr.style.display=tr.innerText.toLowerCase().includes(q)?'':'none')});
 if(typeof Chart!=='undefined'&&window.clinicCharts){
  const c=window.clinicCharts;
  const visit=document.getElementById('visitChart');
  if(visit)new Chart(visit,{type:'bar',data:{labels:c.months,datasets:[{label:'Kunjungan',data:c.visits,backgroundColor:'#8b2344',borderRadius:7,maxBarThickness:35}]},options:{responsive:true,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true,grid:{color:'#f1edf1'}},x:{grid:{display:false}}}}});
  const st=document.getElementById('statusChart');
  if(st)new Chart(st,{type:'doughnut',data:{labels:c.statusLabels,datasets:[{data:c.statusValues,backgroundColor:['#800020','#bd6c83','#e2b6c3','#d9d4dc'],borderWidth:0}]},options:{responsive:true,cutout:'68%',plugins:{legend:{position:'bottom',labels:{usePointStyle:true,boxWidth:8,padding:15}}}}});
 }
 if(typeof Chart!=='undefined'&&window.incomeData){
  const el=document.getElementById('incomeChart');if(el){const d=[...window.incomeData].reverse();new Chart(el,{type:'line',data:{labels:d.map(x=>x.bulan),datasets:[{label:'Pendapatan',data:d.map(x=>Number(x.total)),borderColor:'#800020',backgroundColor:'#80002020',fill:true,tension:.35}]},options:{responsive:true,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true}}}})}
 }
});
