console.log('run')
let chartDivs = document.getElementById('chart-profile-visit');
// let thanalDatas = JSON.parse(chartDivs.getAttribute('data-thanal'));
// let surakshaDatas = JSON.parse(chartDivs.getAttribute('data-suraksha'));
// let labels = JSON.parse(chartDivs.getAttribute('data-labels'));
function safeJsonParse(jsonStr) {
    try {
        return JSON.parse(jsonStr);
    } catch (e) {
        console.warn("Invalid JSON:", jsonStr);
        return []; // or default value
    }
}

let thanalDatas = safeJsonParse(chartDivs.getAttribute('data-thanal'));
let surakshaDatas = safeJsonParse(chartDivs.getAttribute('data-suraksha'));
let labels = safeJsonParse(chartDivs.getAttribute('data-labels'));

console.log(labels)
var optionsProfileVisit = {
	annotations: {
		position: 'back'
	},
	dataLabels: {
		enabled:false
	},
	chart: {
		type: 'bar',
		height: 300
	},
	fill: {
		opacity:1
	},
	plotOptions: {
		bar: {
			horizontal: false,
			columnWidth: '40%',
			endingShape: 'rounded'
		}
	},
	series: [
		{
			name: 'Thanal',
			data: thanalDatas
		},
		{
			name: 'Suraksha',
			data: surakshaDatas
		}
	],
	colors: ['#43be68', '#aee855'],  
	xaxis: {
		categories: labels
	},
}

// Get the div
let chartDiv = document.getElementById('chart-visitors-profile');

// Read the data attributes
let thanalCount = parseInt(chartDiv.getAttribute('data-thanal')) || 0;
let surakshaCount = parseInt(chartDiv.getAttribute('data-suraksha')) || 0;

let optionsVisitorsProfile  = {
	series: [thanalCount, surakshaCount],
	labels: ['Thanal', 'Suraksha'],
	colors: ['#43be68','#aee855'],
	chart: {
		type: 'donut',
		width: '100%',
		height:'350px'
	},
	legend: {
		position: 'bottom'
	},
	plotOptions: {
		pie: {
			donut: {
				size: '30%'
			}
		}
	}
}

// var optionsEurope = {
// 	series: [{
// 		name: 'series1',
// 		data: [310, 800, 600, 430, 540, 340, 605, 805,430, 540, 340, 605]
// 	}],
// 	chart: {
// 		height: 80,
// 		type: 'area',
// 		toolbar: {
// 			show:false,
// 		},
// 	},
// 	colors: ['#5350e9'],
// 	stroke: {
// 		width: 2,
// 	},
// 	grid: {
// 		show:false,
// 	},
// 	dataLabels: {
// 		enabled: false
// 	},
// 	xaxis: {
// 		type: 'datetime',
// 		categories: ["2018-09-19T00:00:00.000Z", "2018-09-19T01:30:00.000Z", "2018-09-19T02:30:00.000Z", "2018-09-19T03:30:00.000Z", "2018-09-19T04:30:00.000Z", "2018-09-19T05:30:00.000Z", "2018-09-19T06:30:00.000Z","2018-09-19T07:30:00.000Z","2018-09-19T08:30:00.000Z","2018-09-19T09:30:00.000Z","2018-09-19T10:30:00.000Z","2018-09-19T11:30:00.000Z"],
// 		axisBorder: {
// 			show:false
// 		},
// 		axisTicks: {
// 			show:false
// 		},
// 		labels: {
// 			show:false,
// 		}
// 	},
// 	show:false,
// 	yaxis: {
// 		labels: {
// 			show:false,
// 		},
// 	},
// 	tooltip: {
// 		x: {
// 			format: 'dd/MM/yy HH:mm'
// 		},
// 	},
// };

// let optionsAmerica = {
// 	...optionsEurope,
// 	colors: ['#008b75'],
// }
// let optionsIndonesia = {
// 	...optionsEurope,
// 	colors: ['#dc3545'],
// }



var chartProfileVisit = new ApexCharts(document.querySelector("#chart-profile-visit"), optionsProfileVisit);
var chartVisitorsProfile = new ApexCharts(document.getElementById('chart-visitors-profile'), optionsVisitorsProfile)
// var chartEurope = new ApexCharts(document.querySelector("#chart-europe"), optionsEurope);
// var chartAmerica = new ApexCharts(document.querySelector("#chart-america"), optionsAmerica);
// var chartIndonesia = new ApexCharts(document.querySelector("#chart-indonesia"), optionsIndonesia);



// chartIndonesia.render();
// chartAmerica.render();
// chartEurope.render();
chartProfileVisit.render();
chartVisitorsProfile.render()