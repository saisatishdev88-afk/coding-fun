<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $header_imgs[0]->about_image ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>About Us</h3>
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
                        <li class="breadcrumb-item"><a href="#">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">About Us</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-2 cmscontent abtcontent">
        <div class="row pb-5 justify-content-center">
            <div class="col-lg-10 text-center">
                <h3 class="pb-3">Our Story</h3>
                <?= $about[0]->our_story_description ?>
            </div>
        </div>
        <div class="row pb-5 justify-content-center">
            <div class="col-lg-10 text-center">
                <h3 class="pb-3 text-black">At Dottholidays, we are on a Vision & mission</h3>
                <div class="row">
                    <div class="col-lg-6 col-md-6">
                        <img src="<?= base_url() ?>uploads/<?= $about[0]->vision_image ?>" alt="" class="mb-2 img-fluid">
                        <h5 class="org-col">Vision</h5>
                        <?= $about[0]->vision_description ?>
                    </div>
                    <div class="col-lg-6 col-md-6">
                        <img src="<?= base_url() ?>uploads/<?= $about[0]->mission_image ?>" alt="" class="mb-2 img-fluid">
                        <h5 class="org-col">Mission</h5>
                        <?= $about[0]->mission_description ?>
                    </div>
                </div>
            </div>
        </div>

    </div>
</div>
<div class="org-bg pt-5">
    <div class="cmscontent">
        <div class="row justify-content-center">
            <div class="col-lg-11 col-md-12">
                <div class="row pb-5 justify-content-lg-between justify-content-md-center justify-content-sm-center justify-content-center">
                    <div class="col-lg-3 col-md-4 col-sm-4 col-6 align-self-center">
                        <img src="<?= base_url() ?>uploads/<?= $about[0]->creators_image1 ?>" alt="" class="rounded-circle img-fluid img-thumbnail shadow-sm">
                    </div>
                    <div class="col-lg-7 col-md-12 align-self-center">
                        <h3 class="text-center text-white pb-3">Meet the creators</h3>
                        <?= $about[0]->creators_description ?>
                    </div>
                    <div class="col-lg-2 col-md-3 col-sm-4 col-6 align-self-center">
                        <img src="<?= base_url() ?>uploads/<?= $about[0]->creators_image2 ?>" alt="" class="logo">
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<div class="cust-container cmscontent mb-3 py-5">
    <div class="row">
        <div class="col-lg-12">
            <h3 class="text-center text-black pb-2">Our Services</h3>
        </div>
    </div>
    <div class="row abt-services">
        <?php foreach ($our_services as $row) { ?>
            <div class="col-lg-4 col-md-4 col-sm-6">
                <div class="abt-picture"><img src="<?= base_url() ?>uploads/<?= $row->image ?>" class="img-fluid"></div>
                <h4><?= $row->title ?></h4>
            </div>
        <?php } ?>

    </div>
</div>
</div>


<div class="contianer-fluid">
    <div class="row no-gutters bg-org-light">
        <div class="col-lg-6 col-md-6 align-self-center">
            <div class="group-whiteblock">
                <h3 class="org-col pb-3"><?= $about[0]->staff_title ?></h3>
                <?= $about[0]->staff_description ?>
            </div>
        </div>
        <div class="col-lg-6 col-md-6">
            <img src="<?= base_url() ?>uploads/<?= $about[0]->staff_image ?>" alt="" class="img-fluid">
        </div>
    </div>
</div>
<div class="branchmap-box">
    <div class="cust-container position-relative">
        <div class="pb-3 cmscontent">
            <div class="row">
                <div class="col-lg-12">
                    <h3 class="pb-5 text-center">Branches</h3>
                </div>
            </div>
            <div class="offbranches" id="branches">
                <div class="row py-2">
                    <?php foreach ($branches as $row) { ?>
                        <div class="col-lg-4 col-md-6">
                            <div class="card">
                                <div class="card-body">
                                    <img src="<?= base_url() ?>uploads/<?= $row->image ?>" alt="" class="rounded-circle shadow-sm">
                                    <h6 class="card-title"><?= $row->branch_name ?></h6>
                                    <p><?= $row->address ?></p>
                                </div>
                            </div>
                        </div>
                    <?php } ?>
                </div>
            </div>
        </div>
    </div>
</div>

