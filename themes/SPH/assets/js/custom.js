$(document).ready(function(){
	$('body').on('click', '#search_filter_controls_btn', function(){
		$('#search_filters_wrapper').toggleClass('hidden-sm-down');
	});
	$('body').on('click', '.variant-link', function(){
		var link = $(this).data('link');
		window.location.href = link;
	});
});
