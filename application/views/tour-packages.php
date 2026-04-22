<style>
    .current {
        background:#ff5801;
        color:#fff;
        border: none;
    }
</style>


<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $tour_image ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3><?= $place ?></h3>
            </div>
        </div>
    </div>
</div>
<div class="breadbg">
    <div class="cust-container">
        <div class="row">
            <div class="col-lg-12 col-md-12">
                <nav aria-label="breadcrumb position-relative">
                    <ul class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="#"><?= $tour_type ?></a></li>
                        <li class="breadcrumb-item"><a href="#">Group Tours</a></li>
                        <li class="breadcrumb-item active" aria-current="page"><?= $place ?></li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="row pt-3 pb-5">
        <div align="center" id="myDIV">
            <button class="filter-button current" data-filter="all">All</button>
            <button class="filter-button" data-filter="individual">Individual Tours</button>
            <button class="filter-button" data-filter="grptours">Group Tours</button>
            <button class="filter-button" data-filter="mice">MICE</button>
        </div>
        <br/>

        <?php
        foreach ($tour_packages as $row) {

            if ($row->type == 'Group tours' || $row->type == 'Individual tours' || $row->type == 'Mice') {
                $type = 'all';
            }

            if ($row->type == 'Individual tours') {
                $type = 'individual';
            }
            if ($row->type == 'Group tours') {
                $type = 'grptours';
            }
            if ($row->type == 'Mice') {
                $type = 'mice';
            }
            ?>
            <div class="col-lg-4 col-md-6 col-sm-6 filter <?= $type ?>">
                <div class="gallery_product">
                    <a href="<?= base_url() ?>tour_package_view/<?= $row->slug ?>"><img src="<?= base_url() ?>uploads/<?= $row->image ?>" class="img-fluid"></a>
                    <div class="trpcatg"><?= $row->type ?></div>
                    <div class="trpkgbox">
                        <h3><a href="<?= base_url() ?>tour_package_view/<?= $row->slug ?>"><?= $row->title ?></a></h3>
                        <p><?= $row->slot ?></p>
                    </div>
                </div>
            </div>
        <?php } ?>
        <!--        <div class="col-lg-4 col-md-6 col-sm-6 filter individual ">
                    <div class="gallery_product">
                        <a href="tour-package-view.php"><img src="<?= base_url() ?>assets/images/rj-2.jpg" class="img-fluid"></a>
                        <div class="trpcatg">Individual</div>
                        <div class="trpkgbox">
                            <h3><a href="tour-package-view.php">Best of Rajasthan</a></h3>
                            <p>10 Nights 11 Days</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 col-sm-6 filter grptours">
                    <div class="gallery_product">
                        <a href="tour-package-view.php"><img src="<?= base_url() ?>assets/images/rj-3.jpg" class="img-fluid"></a>
                        <div class="trpcatg">Group</div>
                        <div class="trpkgbox">
                            <h3><a href="tour-package-view.php">Best of Rajasthan</a></h3>
                            <p>10 Nights 11 Days</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 col-sm-6 filter mice">
                    <div class="gallery_product">
                        <a href="tour-package-view.php"><img src="<?= base_url() ?>assets/images/rj-4.jpg" class="img-fluid"></a>
                        <div class="trpcatg">Mice</div>
                        <div class="trpkgbox">
                            <h3><a href="tour-package-view.php">Best of Rajasthan</a></h3>
                            <p>10 Nights 11 Days</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 col-sm-6 gallery_product filter mice">
                    <div class="gallery_product">
                        <a href="tour-package-view.php"><img src="<?= base_url() ?>assets/images/rj-5.jpg" class="img-fluid"></a>
                        <div class="trpcatg">Mice</div>
                        <div class="trpkgbox">
                            <h3><a href="tour-package-view.php">Best of Rajasthan</a></h3>
                            <p>10 Nights 11 Days</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 col-sm-6  filter grptours">
                    <div class="gallery_product">
                        <a href="tour-package-view.php"><img src="<?= base_url() ?>assets/images/rj-6.jpg" class="img-fluid"></a>
                        <div class="trpcatg">Group</div>
                        <div class="trpkgbox">
                            <h3><a href="tour-package-view.php">Best of Rajasthan</a></h3>
                            <p>10 Nights 11 Days</p>
                        </div>
                    </div>
                </div>-->


    </div>
</div>
<script type="text/javascript">
    var btnContainer = document.getElementById("myDIV");

// Get all buttons with class="btn" inside the container
    var btns = btnContainer.getElementsByClassName("filter-button");

// Loop through the buttons and add the active class to the current/clicked button
    for (var i = 0; i < btns.length; i++) {
        btns[i].addEventListener("click", function () {
            var current = document.getElementsByClassName("current");
            current[0].className = current[0].className.replace(" current", "");
            this.className += " current";
        });
    }
</script>